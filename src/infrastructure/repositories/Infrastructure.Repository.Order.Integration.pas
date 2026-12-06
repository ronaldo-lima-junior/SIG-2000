unit Infrastructure.Repository.Order.Integration;

interface

{$REGION 'uses'}
uses
   Infrastructure.Repository.Default,
   App.Interfaces.OrderIntegrationRepository,
   App.Interfaces.DatabaseConnection,
   Generics.Collections,
   FireDAC.Comp.Client,
   SysUtils,
   App.Entities.Order.Integration,
   StrUtils,
   FireDAC.Stan.Param;
{$ENDREGION}

type
   TOrderIntegrationRepository = class(TDefaultRepository, IOrderIntegrationRepository)
   private
      function getId: integer;
   public
      function getAll: TObjectList<TOrderIntegration>;
      function getById(const id: Integer): TOrderIntegration;
      procedure add(Integration: TOrderIntegration);
      procedure update(const Integration: TOrderIntegration);

      constructor Create(const connection: IDatabaseConnection);
   end;

implementation

{ TOrderIntegrationRepository }

procedure TOrderIntegrationRepository.add(Integration: TOrderIntegration);
const
   SQL_BASE: String = 'insert into IMPORTACAO_TENTATIVA (ID, COD_PEDIDO_PORTAL, INICIO, FIM, STATUS, '+
                      '  MENSAGEM, TENTATIVA_ORIGEM_ID) '+
                      'values (:ID, :COD_PEDIDO_PORTAL, :INICIO, :FIM, :STATUS, :MENSAGEM, :TENTATIVA_ORIGEM_ID) ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;
         Integration.Id := getId;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := Integration.Id;
         Query.ParamByName('COD_PEDIDO_PORTAL').AsInteger := Integration.PortalId;
         Query.ParamByName('INICIO').AsDateTime := Integration.Start;
         if Integration.&End > 0 then
            Query.ParamByName('FIM').AsDateTime := Integration.&End;

         Query.ParamByName('STATUS').AsString := Integration.StatusValue;
         Query.ParamByName('MENSAGEM').AsString := Integration.Message;

         if Integration.OriginId > 0 then
            Query.ParamByName('TENTATIVA_ORIGEM_ID').AsInteger := Integration.OriginId;

         Query.ExecSQL;
         Query.Connection.Commit;
      except
         if (Assigned(Query)) and (Query.Connection.InTransaction) then
            Query.Connection.Rollback;

         raise;
      end;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

constructor TOrderIntegrationRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create(connection);
end;

function TOrderIntegrationRepository.getAll: TObjectList<TOrderIntegration>;
const
   SQL_BASE: String = 'select ID, COD_PEDIDO_PORTAL, INICIO, FIM, STATUS, MENSAGEM, TENTATIVA_ORIGEM_ID '+
                      'from IMPORTACAO_TENTATIVA order by INICIO desc ';
var
   Query: TFDQuery;
   Integration: TOrderIntegration;
begin
   Query := nil;
   Result := TObjectList<TOrderIntegration>.Create;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.Open;

         while not Query.Eof do
         begin
            Integration := TOrderIntegration.Create;
            Integration.Id := Query.FieldByName('ID').AsInteger;
            Integration.PortalId := Query.FieldByName('COD_PEDIDO_PORTAL').AsInteger;
            Integration.Start := Query.FieldByName('INICIO').AsDateTime;
            if not Query.FieldByName('FIM').IsNull then
               Integration.&End := Query.FieldByName('FIM').AsDateTime;

            Integration.StatusValue := Query.FieldByName('STATUS').AsString;
            Integration.Message := Query.FieldByName('MENSAGEM').AsString;
            if not Query.FieldByName('TENTATIVA_ORIGEM_ID').IsNull then
               Integration.OriginId := Query.FieldByName('TENTATIVA_ORIGEM_ID').AsInteger;

            Result.Add(Integration);
            Query.Next;
         end;
      except
         FreeAndNil(Result);

         raise;
      end;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

function TOrderIntegrationRepository.getById(const id: Integer): TOrderIntegration;
const
   SQL_BASE: String = 'select ID, COD_PEDIDO_PORTAL, INICIO, FIM, STATUS, MENSAGEM, TENTATIVA_ORIGEM_ID '+
                      'from IMPORTACAO_TENTATIVA  where ID = :ID ';
var
   Query: TFDQuery;
begin
   Query := nil;
   Result := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := id;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TOrderIntegration.Create;

            Result := TOrderIntegration.Create;
            Result.Id := Query.FieldByName('ID').AsInteger;
            Result.PortalId := Query.FieldByName('COD_PEDIDO_PORTAL').AsInteger;
            Result.Start := Query.FieldByName('INICIO').AsDateTime;
            if not Query.FieldByName('FIM').IsNull then
               Result.&End := Query.FieldByName('FIM').AsDateTime;

            Result.StatusValue := Query.FieldByName('STATUS').AsString;
            Result.Message := Query.FieldByName('MENSAGEM').AsString;
            if not Query.FieldByName('TENTATIVA_ORIGEM_ID').IsNull then
               Result.OriginId := Query.FieldByName('TENTATIVA_ORIGEM_ID').AsInteger;

            Query.Next;
         end;
      except
         if Assigned(Result) then
            FreeAndNil(Result);

         raise;
      end;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

function TOrderIntegrationRepository.getId: integer;
const
   SQL_BASE: String = 'select (coalesce(max(ID), 0) + 1) ID from IMPORTACAO_TENTATIVA ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.Open;
         Result := Query.FieldByName('ID').AsInteger;
      except
         raise;
      end;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

procedure TOrderIntegrationRepository.update(const Integration: TOrderIntegration);
const
   SQL_BASE: String = 'update IMPORTACAO_TENTATIVA '+
                      'set COD_PEDIDO_PORTAL = :COD_PEDIDO_PORTAL, '+
                      '    INICIO = :INICIO, '+
                      '    FIM = :FIM, '+
                      '    STATUS = :STATUS, '+
                      '    MENSAGEM = :MENSAGEM, '+
                      '    TENTATIVA_ORIGEM_ID = :TENTATIVA_ORIGEM_ID '+
                      'where (ID = :ID)  ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := Integration.Id;
         Query.ParamByName('COD_PEDIDO_PORTAL').AsInteger := Integration.PortalId;
         Query.ParamByName('INICIO').AsDateTime := Integration.Start;
         Query.ParamByName('FIM').AsDateTime := Integration.&End;
         Query.ParamByName('STATUS').AsString := Integration.StatusValue;
         Query.ParamByName('MENSAGEM').AsString := Integration.Message;
         if Integration.OriginId > 0 then
            Query.ParamByName('TENTATIVA_ORIGEM_ID').AsInteger := Integration.OriginId;

         Query.ExecSQL;
         Query.Connection.Commit;
      except
         if (Assigned(Query)) and (Query.Connection.InTransaction) then
            Query.Connection.Rollback;

         raise;
      end;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

end.
