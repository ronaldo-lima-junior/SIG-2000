unit Infrastructure.Providers.DummyJson;

interface
{$REGION 'Uses'}
uses
   App.Entities.Order.Provider,
   App.Interfaces.OrderProvider,
   System.Net.HttpClient,
   System.Net.URLClient,
   System.Classes,
   SysUtils,
   JSON,
   App.Exceptions.OrderProvider,
   App.Entities.Customer.Provider;
{$ENDREGION}

type
   TDummyJsonProvider = class(TInterfacedObject, IOrderProvider)
   private
      FClient: THTTPClient;
      FUserName: String;
      FPassword: String;
      FUrlBase: String;
      FAccessToken: string;
      FRefreshToken: string;

      function postJson(const url, json: String): IHTTPResponse;
      procedure authenticate;
      procedure refreshSession;
      procedure readTokens(const response: IHTTPResponse);
      function parseJsonObject(const json: string): TJSONObject;
      function jsonString(Json: TJSONObject; const name: string): string;
      function requestOrder(const portalId: Integer): IHTTPResponse;
      function requestCustomer(const userId: integer): IHTTPResponse;
      function parseOrder(const json: string): TOrderProvider;
      function parseCustomer(const json: string): TCustomerProvider;
      function requiredNumber(obj: TJSONObject; const field: string): TJSONNumber;
   public
      function getOrder(const portalId: Integer): TOrderProvider;
      function getCustomer(const userId: Integer): TCustomerProvider;

      constructor Create(const urlBase, userName, password: string);
      destructor Destroy; override;
   end;

implementation

{ TDummyJsonProvider }

procedure TDummyJsonProvider.authenticate;
const
   JSON: String = '{"username": "%s", "password": "%s"}';
var
   Response: IHTTPResponse;
begin
   Response := postJson(FUrlBase + '/auth/login',
      Format(JSON, [FuserName, FPassword]));
   if Response.StatusCode <> 200 then
      raise EOrderProviderAuthenticationException.Create('Falha ao autenticar na plataforma.');

   readTokens(Response);
end;

constructor TDummyJsonProvider.Create(const urlBase, userName, password: string);
begin
   inherited Create;

   FUserName := userName;
   FPassword := password;
   FUrlBase := urlBase;

   FClient := THTTPClient.Create;
end;

destructor TDummyJsonProvider.Destroy;
begin
   FreeAndNil(FClient);

   inherited;
end;

function TDummyJsonProvider.getCustomer(const userId: Integer): TCustomerProvider;
var
   Response: IHTTPResponse;
begin
   if FAccessToken.IsEmpty then
      authenticate;

   Response := requestCustomer(userId);
   if Response.StatusCode = 401 then
   begin
      refreshSession;
      Response := requestCustomer(userId);

      if Response.StatusCode = 401 then
         raise EOrderProviderAuthenticationException.Create('A autenticação foi recusada após renovar a sessão.');

   end;

   if Response.StatusCode = 404 then
      raise EOrderProviderNotFoundException.CreateFmt('Cliente %d não encontrado.', [userId]);

   if (Response.StatusCode < 200) or (Response.StatusCode >= 300) then
      raise EOrderProviderApiException.CreateFmt('Erro na API. HTTP %d: %s',
         [Response.StatusCode, Response.ContentAsString]);

   Result := parseCustomer(Response.ContentAsString);
end;

function TDummyJsonProvider.getOrder(const portalId: Integer): TOrderProvider;
var
   Response: IHTTPResponse;
begin
   if FAccessToken.IsEmpty then
      authenticate;

   Response := requestOrder(portalId);
   if Response.StatusCode = 401 then
   begin
      refreshSession;
      Response := requestOrder(portalId);

      if Response.StatusCode = 401 then
         raise EOrderProviderAuthenticationException.Create('A autenticação foi recusada após renovar a sessão.');

   end;

   if Response.StatusCode = 404 then
      raise EOrderProviderNotFoundException.CreateFmt('Pedido %d não encontrado.', [portalId]);

   if (Response.StatusCode < 200) or (Response.StatusCode >= 300) then
      raise EOrderProviderApiException.CreateFmt('Erro na API. HTTP %d: %s',
         [Response.StatusCode, Response.ContentAsString]);

   Result := parseOrder(Response.ContentAsString);
end;

function TDummyJsonProvider.jsonString(Json: TJSONObject; const name: string): string;
var
   Value: TJsonValue;
begin
   Value := Json.GetValue(name);

   if not Assigned(Value) then
    raise EOrderProviderApiException.CreateFmt('Campo %s ausente na resposta.', [name]);

  Result := Value.Value;
end;

function TDummyJsonProvider.parseCustomer(const json: string): TCustomerProvider;
var
   JsonValue: TJSONValue;
   JsonObject: TJSONObject;
begin
   JsonValue := nil;
   Result := nil;
   try
      try
         JsonValue := TJSONObject.ParseJSONValue(json);
         if not (JsonValue is TJSONObject) then
            raise EOrderProviderApiException.Create('Estrutura do cliente inválido');

         JsonObject := TJSONObject(JsonValue);
         Result := TCustomerProvider.Create;
         Result.Id := requiredNumber(JsonObject, 'id').AsInt;
         Result.LastName := jsonString(JsonObject, 'lastName');
         Result.FirstName := jsonString(JsonObject, 'firstName');
      except
         if Assigned(Result) then
            FreeAndNil(Result);

         raise;
      end;
   finally
      if Assigned(JsonValue) then
         FreeAndNil(JsonValue);

   end;
end;

function TDummyJsonProvider.parseJsonObject(const json: string): TJSONObject;
var
   Value: TJSONValue;
begin
   Value := TJSONObject.ParseJSONValue(json);

   if not (Value is TJSONObject) then
   begin
      Value.Free;

      raise EOrderProviderAuthenticationException.Create('Resposta JSON inválida.');
   end;

   Result := TJSONObject(Value);
end;

function TDummyJsonProvider.parseOrder(const json: string): TOrderProvider;
var
   JsonValue: TJSONValue;
   JsonObject: TJSONObject;
   ProductValue: TJSONValue;
   Products: TJSONArray;
   i: integer;
   ProductObject: TJSONObject;
   Item: TProductProvider;
begin
   JsonValue := nil;
   Result := nil;
   try
      try
         JsonValue := TJSONObject.ParseJSONValue(json);
         if not (JsonValue is TJSONObject) then
            raise EOrderProviderApiException.Create('Estrutura do pedido inválido');

         JsonObject := TJSONObject(JsonValue);
         Result := TOrderProvider.Create;
         Result.Id := requiredNumber(JsonObject, 'id').AsInt;
         Result.UserId := requiredNumber(JsonObject, 'userId').AsInt;
         Result.Total := requiredNumber(JsonObject, 'discountedTotal').AsDouble;

         ProductValue := JsonObject.GetValue('products');
         if not (ProductValue is TJSONArray) then
            raise EOrderProviderApiException.Create('Esturutura dos produtos inválida.');

         Products := TJSONArray(ProductValue);
         for i := 0 to Products.Count - 1 do
         begin
            ProductValue := Products.Items[i];
            if not (ProductValue is TJSONObject) then
               raise EOrderProviderApiException.CreateFmt('Produto inválido na posição %d.', [i + 1]);

            ProductObject := TJSONObject(ProductValue);
            Item := TProductProvider.Create;
            Item.Id := requiredNumber(ProductObject, 'id').AsInt;
            Item.Quantity := requiredNumber(ProductObject, 'quantity').AsInt;
            Item.Price := requiredNumber(ProductObject, 'price').AsDouble;
            Item.Total := requiredNumber(ProductObject, 'discountedTotal').AsDouble;

            Result.Products.Add(Item);
         end;

      except
         on E: Exception do
         begin
            if Assigned(Result) then
               FreeAndNil(Result);

            raise Exception.Create(E.Message);
         end;

      end;
   finally
      if Assigned(JsonValue) then
         FreeAndNil(JsonValue);

   end;
end;

function TDummyJsonProvider.postJson(const url, json: String): IHTTPResponse;
var
   Headers: TNetHeaders;
   Content: TStringStream;
begin
   Content := nil;
   try
      SetLength(Headers, 2);

      Headers[0] := TNameValuePair.Create('Content-Type', 'application/json');
      Headers[1] := TNameValuePair.Create('Accept', 'application/json');

      Content := TStringStream.Create(json, TEncoding.UTF8);
      Result := FClient.Post(url, Content, nil, Headers);
   finally
      if Assigned(Content) then
         FreeAndNil(Content);

   end;
end;

procedure TDummyJsonProvider.readTokens(const response: IHTTPResponse);
var
   Json: TJSONObject;
begin
   Json := nil;
   try
      Json := parseJsonObject(response.ContentAsString);
      FAccessToken := JsonString(Json, 'accessToken');
      FRefreshToken := JsonString(Json, 'refreshToken');
   finally
      if Assigned(Json) then
         FreeAndNil(Json);

   end;
end;

procedure TDummyJsonProvider.refreshSession;
var
   Json: TJSONObject;
   Response: IHTTPResponse;
begin
   Json := nil;
   try
      Json := TJSONObject.Create;
      Json.AddPair('refreshToken', FRefreshToken);
      Response := PostJson(IncludeTrailingPathDelimiter(FUrlBase) + 'auth/refresh', json.ToString);

      if Response.StatusCode <> 200 then
         raise EOrderProviderAuthenticationException.Create('Falha ao renovar a sessão da plataforma.');

      ReadTokens(Response);
   finally
      if Assigned(Json) then
         FreeAndNil(Json);

   end;
end;

function TDummyJsonProvider.requestCustomer(const userId: integer): IHTTPResponse;
var
   Headers: TNetHeaders;
begin
   SetLength(Headers, 2);

   Headers[0] := TNameValuePair.Create(
      'Authorization',
      'Bearer ' + FAccessToken
   );

   Headers[1] := TNameValuePair.Create(
      'Accept',
      'application/json'
   );

   Result := FClient.Get(
      FUrlBase + '/users/' + IntToStr(userId),
      nil,
      Headers
   );
end;

function TDummyJsonProvider.requestOrder(const portalId: Integer): IHTTPResponse;
var
   Headers: TNetHeaders;
begin
   SetLength(Headers, 2);

   Headers[0] := TNameValuePair.Create(
      'Authorization',
      'Bearer ' + FAccessToken
   );

   Headers[1] := TNameValuePair.Create(
      'Accept',
      'application/json'
   );

   Result := FClient.Get(
      FUrlBase + '/auth/carts/' + IntToStr(portalId),
      nil,
      Headers
   );
end;

function TDummyJsonProvider.requiredNumber(obj: TJSONObject;
  const field: string): TJSONNumber;
var
   Value: TJSONValue;
begin
   Value := obj.GetValue(field);

   if not (Value is TJSONNumber) then
      raise EOrderProviderApiException.CreateFmt('Campo numérico inválido ou ausente: %s', [field]);

   Result := TJSONNumber(Value);
end;

end.
