unit Infrastructure.Repository.Order;

interface

{$REGION 'uses'}
uses
   Infrastructure.Repository.Default,
   App.Interfaces.OrderRepository,
   App.Interfaces.DatabaseConnection,
   Generics.Collections,
   FireDAC.Comp.Client,
   SysUtils,
   App.Entities.Order,
   StrUtils,
   FireDAC.Stan.Param, App.Exceptions.OrderIntegration;
{$ENDREGION}

type
   TOrderRepository = class(TDefaultRepository, IOrderRepository)
   private
      function getId: Integer;
   public
      procedure add(Order: TOrder);
      function getByPortalId(const portalId: Integer): TOrder;
      function search(const id, portalId, customerId: integer; const customerName: String): TObjectList<TOrder>;
      function getById(const id: Integer): TOrder;

      constructor Create(const connection: IDatabaseConnection);
   end;

implementation

{ TOrderRepository }

procedure TOrderRepository.add(Order: TOrder);
const
   SQL_BASE: String = 'insert into PEDIDO (ID, COD_PORTAL, CLIENTE_ID, DATA_IMPORTACAO, TOTAL_LIQUIDO) '+
                     ' values (:ID, :COD_PORTAL, :CLIENTE_ID, :DATA_IMPORTACAO, :TOTAL_LIQUIDO) ';
   SQL_ITEM: String = 'insert into PEDIDO_ITEM (PEDIDO_ID, SEQUENCIA, PRODUTO_ID, QUANTIDADE, PRECO_UNITARIO, '+
                      'TOTAL_LIQUIDO) '+
                      'values (:PEDIDO_ID, :SEQUENCIA, :PRODUTO_ID, :QUANTIDADE, :PRECO_UNITARIO, :TOTAL_LIQUIDO) ';
   SQL_STOCK: String = 'update ESTOQUE set QTD_RESERVADA = QTD_RESERVADA + :QUANTIDADE '+
                        'where PRODUTO_ID = :PRODUTO_ID and (QTD_FISICA - QTD_RESERVADA) >= :QUANTIDADE ';
var
   Query: TFDQuery;
   Item: TOrderItem;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;

         Query.SQL.Text := SQL_BASE;
         Order.Id := getId;
         Query.ParamByName('ID').AsInteger := Order.Id;
         Query.ParamByName('COD_PORTAL').AsInteger := Order.Portalid;
         Query.ParamByName('CLIENTE_ID').AsInteger := Order.CustomerId;
         Query.ParamByName('DATA_IMPORTACAO').AsDate := Order.Date;
         Query.ParamByName('TOTAL_LIQUIDO').AsFloat := Order.Total;
         Query.ExecSQL;

         Query.SQL.Clear;

         for Item in Order.Items do
         begin
            Query.Params.Clear;
            Query.SQL.Text := SQL_ITEM;
            Query.ParamByName('PEDIDO_ID').AsInteger := Order.Id;
            Query.ParamByName('SEQUENCIA').AsInteger := Item.Sequence;
            Query.ParamByName('PRODUTO_ID').AsInteger := Item.ProductId;
            Query.ParamByName('QUANTIDADE').AsInteger := Item.Quantity;
            Query.ParamByName('PRECO_UNITARIO').AsFloat := Item.Price;
            Query.ParamByName('TOTAL_LIQUIDO').AsFloat := Item.Total;

            Query.ExecSQL;

            Query.SQL.Text := SQL_STOCK;
            Query.ParamByName('PRODUTO_ID').AsInteger := Item.ProductId;
            Query.ParamByName('QUANTIDADE').AsInteger := Item.Quantity;
            Query.ExecSQL;
            if Query.RowsAffected = 0 then
               raise EOrderIntegrationInsufficientStockException.CreateFmt('Produto %d com saldo indisponível',
                  [Item.ProductId]);

         end;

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

constructor TOrderRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create(connection);
end;

function TOrderRepository.getById(const id: Integer): TOrder;
const
   SQL_BASE: String = 'select A.PEDIDO_ID, A.SEQUENCIA, A.PRODUTO_ID, C.DESCRICAO, A.QUANTIDADE, '+
                     'A.PRECO_UNITARIO, A.TOTAL_LIQUIDO, D.NOME, B.COD_PORTAL, B.CLIENTE_ID, B.DATA_IMPORTACAO, B.TOTAL_LIQUIDO '+
                     'from PEDIDO_ITEM A '+
                     'join PEDIDO B on B.ID = A.PEDIDO_ID '+
                     'join PRODUTO C on C.ID = A.PRODUTO_ID '+
                     'join CLIENTE D on D.ID = B.CLIENTE_ID '+
                     'where A.PEDIDO_ID = :PEDIDO_ID ';
var
   Query: TFDQuery;
   Item: TOrderItem;
begin
   Query := nil;
   Result := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('PEDIDO_ID').AsInteger := id;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
            begin
               Result := TOrder.Create;

               Result.Id := Query.FieldByName('PEDIDO_ID').AsInteger;
               Result.Portalid := Query.FieldByName('COD_PORTAL').AsInteger;
               Result.CustomerId := Query.FieldByName('CLIENTE_ID').AsInteger;
               Result.Date := Query.FieldByName('DATA_IMPORTACAO').AsDateTime;
               Result.Total := Query.FieldByName('TOTAL_LIQUIDO').AsFloat;
               Result.CustomerName := Query.FieldByName('NOME').AsString;
            end;

            Item := TOrderItem.Create;
            Item.OrderId := Result.Id;
            Item.Sequence := Query.FieldByName('SEQUENCIA').AsInteger;
            Item.ProductId := Query.FieldByName('PRODUTO_ID').AsInteger;
            Item.Quantity := Query.FieldByName('QUANTIDADE').AsInteger;
            Item.Price := Query.FieldByName('PRECO_UNITARIO').AsFloat;
            Item.Total := Query.FieldByName('TOTAL_LIQUIDO').AsFloat;
            Item.ProductDescription := Query.FieldByName('DESCRICAO').AsString;

            Result.Items.Add(Item);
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

function TOrderRepository.getByPortalId(const portalId: Integer): TOrder;
const
   SQL_BASE: String = 'select ID, COD_PORTAL, CLIENTE_ID, DATA_IMPORTACAO, TOTAL_LIQUIDO from PEDIDO '+
                        'where COD_PORTAL = :COD_PORTAL  ';
var
   Query: TFDQuery;
begin
   Query := nil;
   Result := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('COD_PORTAL').AsInteger := portalid;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TOrder.Create;

            Result.Id := Query.FieldByName('ID').AsInteger;
            Result.Portalid := Query.FieldByName('COD_PORTAL').AsInteger;
            Result.Date := Query.FieldByName('DATA_IMPORTACAO').AsDateTime;
            Result.Total := Query.FieldByName('TOTAL_LIQUIDO').AsFloat;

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

function TOrderRepository.getId: Integer;
const
   SQL_BASE: String = 'SELECT GEN_ID(GEN_PEDIDO, 1) AS ID FROM RDB$DATABASE ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      Query := NewQuery;
      Query.SQL.Text := SQL_BASE;
      Query.Open;
      Result := Query.FieldByName('ID').AsInteger;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

function TOrderRepository.search(const id, portalId, customerId: integer; const customerName: String): TObjectList<TOrder>;
const
   SQL_BASE: String = 'select A.ID, A.COD_PORTAL, A.CLIENTE_ID, B.NOME, A.DATA_IMPORTACAO, A.TOTAL_LIQUIDO '+
                      'from PEDIDO A join CLIENTE B on B.ID = A.CLIENTE_ID %s order by A.DATA_IMPORTACAO desc ';
var
   Query: TFDQuery;
   Order: TOrder;
   filter, sql: string;
begin
   Query := nil;
   Result := nil;
   try
      try
         Query := NewQuery;
         if id <> 0 then
            filter := Format('where A.ID = %d ', [id]);

         if portalId <> 0 then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' A.COD_PORTAL = %d ', [portalId]);

         if portalId <> 0 then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' A.CLIENTE_ID = %d ', [customerId]);

         if not customerName.IsEmpty then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' UPPER(B.NOME) containing ''%s'' ', [customerName.ToUpper]);

         sql := Format(SQL_BASE, [filter]);
         Query.SQL.Text := sql;
         Query.Open;

         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TObjectList<TOrder>.Create;

            Order := TOrder.Create;
            Order.Id := Query.FieldByName('ID').AsInteger;
            Order.Portalid := Query.FieldByName('COD_PORTAL').AsInteger;
            Order.CustomerId := Query.FieldByName('CLIENTE_ID').AsInteger;
            Order.Date := Query.FieldByName('DATA_IMPORTACAO').AsDateTime;
            Order.Total := Query.FieldByName('TOTAL_LIQUIDO').AsFloat;
            Order.CustomerName := Query.FieldByName('NOME').AsString;
            Result.Add(Order);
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

end.
