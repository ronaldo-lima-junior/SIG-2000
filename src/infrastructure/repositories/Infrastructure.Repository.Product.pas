unit Infrastructure.Repository.Product;

interface

{$REGION 'uses'}
uses
   Infrastructure.Repository.Default,
   App.Interfaces.ProductRepository,
   App.Interfaces.DatabaseConnection,
   Generics.Collections,
   FireDAC.Comp.Client,
   SysUtils,
   App.Entities.Product,
   StrUtils,
   FireDAC.Stan.Param;
{$ENDREGION}

type
   TProductRepository = class(TDefaultRepository, IProductRepository)
   private
      function getId: Integer;
   public
      function search(const id, portalCode: Integer; const description: string): TObjectList<TProduct>;
      procedure delete(const id: integer);
      procedure add(Product: TProduct);
      procedure update(const Product: TProduct);
      function getByPortalId(const Product: TProduct; const portalId: Integer = 0): TProduct;
      function getById(const id: Integer): TProduct;

      constructor Create(const connection: IDatabaseConnection);
   end;

implementation

{ TProductRepository }

procedure TProductRepository.add(Product: TProduct);
const
   SQL_BASE: String = 'insert into PRODUTO (ID, COD_PORTAL, DESCRICAO) '+
                        'values (:ID, :COD_PORTAL, :DESCRICAO) ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.Connection.StartTransaction;
         Product.Id := getId;
         Query.ParamByName('ID').AsInteger := Product.Id;
         Query.ParamByName('COD_PORTAL').AsInteger := Product.PortalId;
         Query.ParamByName('DESCRICAO').AsString := Product.Description;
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

constructor TProductRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create(connection);
end;

procedure TProductRepository.delete(const id: integer);
const
   SQL_BASE: String = 'delete from PRODUTO where ID = :ID';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := id;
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

function TProductRepository.getById(const id: Integer): TProduct;
const
   SQL_BASE: string = 'select A.ID, A.COD_PORTAL, A.DESCRICAO, coalesce(B.QTD_FISICA, 0) QTD_FISICA, '+
                     'coalesce(B.QTD_RESERVADA, 0) QTD_RESERVADA, coalesce(B.QTD_FISICA, 0) - coalesce(B.QTD_RESERVADA, 0) DISPONIVEL '+
                     'from PRODUTO A '+
                     'left join ESTOQUE B on B.PRODUTO_ID = A.ID  '+
                     'where A.ID = :ID ';
var
   Query: TFDQuery;
begin
   Result := nil;
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := id;
         Query.Open;
         while not Query.Eof do
         begin
            Result := TProduct.Create;
            Result.Id := Query.FieldByName('ID').AsInteger;
            Result.Description := Query.FieldByName('DESCRICAO').AsString;
            Result.PortalId := Query.FieldByName('COD_PORTAL').AsInteger;
            Result.Quantity := Query.FieldByName('QTD_FISICA').AsInteger;
            Result.ReservedQuantity := Query.FieldByName('QTD_RESERVADA').AsInteger;
            Result.AvailableQuantity := Query.FieldByName('DISPONIVEL').AsInteger;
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

function TProductRepository.getByPortalId(const Product: TProduct; const portalId: Integer): TProduct;
const
   SQL_BASE: string = 'select A.ID, A.COD_PORTAL, A.DESCRICAO, coalesce(B.QTD_FISICA, 0) QTD_FISICA, '+
                     'coalesce(B.QTD_RESERVADA, 0) QTD_RESERVADA, coalesce(B.QTD_FISICA, 0) - coalesce(B.QTD_RESERVADA, 0) DISPONIVEL '+
                     'from PRODUTO A '+
                     'left join ESTOQUE B on B.PRODUTO_ID = A.ID  '+
                     'where A.COD_PORTAL = :COD_PORTAL and A.ID <> :ID ';
var
   Query: TFDQuery;
   vPortalId, id: Integer;
begin
   Result := nil;
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         id := 0;
         vPortalId := portalId;
         if Assigned(Product) then
         begin
            id := Product.Id;
            vPortalId := Product.PortalId;
         end;

         Query.ParamByName('COD_PORTAL').AsInteger := vPortalId;
         Query.ParamByName('ID').AsInteger := Id;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TProduct.Create;

            Result.Id := Query.FieldByName('ID').AsInteger;
            Result.Description := Query.FieldByName('DESCRICAO').AsString;
            Result.PortalId := Query.FieldByName('COD_PORTAL').AsInteger;
            Result.Quantity := Query.FieldByName('QTD_FISICA').AsInteger;
            Result.ReservedQuantity := Query.FieldByName('QTD_RESERVADA').AsInteger;
            Result.AvailableQuantity := Query.FieldByName('DISPONIVEL').AsInteger;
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

function TProductRepository.getId: Integer;
const
   SQL_BASE: String = 'select (coalesce(max(ID), 0) + 1) ID from PRODUTO';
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

function TProductRepository.search(const id, portalCode: Integer;
  const description: string): TObjectList<TProduct>;
const
   SQL_BASE: string = 'select A.ID, A.COD_PORTAL, A.DESCRICAO, coalesce(B.QTD_FISICA, 0) QTD_FISICA, '+
                     'coalesce(B.QTD_RESERVADA, 0) QTD_RESERVADA, coalesce(B.QTD_FISICA, 0) - coalesce(B.QTD_RESERVADA, 0) DISPONIVEL '+
                     'from PRODUTO A '+
                     'left join ESTOQUE B on B.PRODUTO_ID = A.ID %s '+
                     'order by A.DESCRICAO ';
var
   Query: TFDQuery;
   sql, filter: string;
   Product: TProduct;
begin
   Result := TObjectList<TProduct>.Create;
   Query := nil;
   try
      try
         Query := NewQuery;
         if id <> 0 then
            filter := Format('where ID = %d ', [id]);

         if portalCode <> 0 then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' COD_PORTAL = %d ', [portalCode]);

         if not description.IsEmpty then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' UPPER(DESCRICAO) containing ''%s'' ', [description.ToUpper]);

         sql := Format(SQL_BASE, [filter]);
         Query.SQL.Text := sql;
         Query.Open;
         while not Query.Eof do
         begin
            Product := TProduct.Create;
            Product.Id := Query.FieldByName('ID').AsInteger;
            Product.Description := Query.FieldByName('DESCRICAO').AsString;
            Product.PortalId := Query.FieldByName('COD_PORTAL').AsInteger;
            Product.Quantity := Query.FieldByName('QTD_FISICA').AsInteger;
            Product.ReservedQuantity := Query.FieldByName('QTD_RESERVADA').AsInteger;
            Product.AvailableQuantity := Query.FieldByName('DISPONIVEL').AsInteger;
            Result.Add(Product);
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

procedure TProductRepository.update(const Product: TProduct);
const
   SQL_BASE: String = 'update PRODUTO set COD_PORTAL = :COD_PORTAL, DESCRICAO = :DESCRICAO where ID = :ID';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('COD_PORTAL').AsInteger := Product.PortalId;
         Query.ParamByName('DESCRICAO').AsString := Product.Description;
         Query.ParamByName('ID').AsInteger := Product.Id;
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
