unit Infrastructure.Repository.InventoryMovement;

interface
{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.InventoryMovement,
   Infrastructure.Repository.Default,
   App.Interfaces.InventoryMovementRepository,
   App.Interfaces.DatabaseConnection,
   FireDAC.Comp.Client,
   System.SysUtils,
   FireDAC.Stan.Param,
   Math,
   App.Exceptions.OrderIntegration,
   Data.DB;
{$ENDREGION}

type
   TInventoryMovementRepository = class(TDefaultRepository, IInventoryMovementRepository)
   private
      function getId: Integer;
   public
      procedure add(Movement: TInventoryMovement);
      function filterByProductId(const id: Integer): TObjectList<TInventoryMovement>;

      constructor Create(const connection: IDatabaseConnection);
   end;

implementation

{ TInventoryMovement }

procedure TInventoryMovementRepository.add(Movement: TInventoryMovement);
const
   SQL_LOCK: String = 'select QTD_FISICA, QTD_RESERVADA ' +
                      'from ESTOQUE ' +
                      'where PRODUTO_ID = :PRODUTO_ID ' +
                      'WITH LOCK';
   SQL_BASE: String = 'insert into MOVIMENTO_ESTOQUE (ID, PRODUTO_ID, DATA_HORA, TIPO, QUANTIDADE, MOTIVO, FISICO_ANTERIOR, FISICO_POSTERIOR) '+
                     'values (:ID, :PRODUTO_ID, :DATA_HORA, :TIPO, :QUANTIDADE, :MOTIVO, :FISICO_ANTERIOR, :FISICO_POSTERIOR)  ';
   SQL_UPD: String = 'update ESTOQUE set QTD_FISICA = :QTDE where PRODUTO_ID = :PRODUTO_ID';
var
   Query: TFDQuery;
   physicalQuantity, reservedQuantity, availableQuantity: integer;
begin
   Query := nil;
   try
      try
         Movement.Id := getId;
         Query := NewQuery;
         Query.Connection.StartTransaction;

         Query.SQL.Text := SQL_LOCK;
         Query.ParamByName('PRODUTO_ID').AsInteger := Movement.ProductId;
         Query.Open;

         if Query.IsEmpty then
           raise EOrderIntegrationInsufficientStockException.CreateFmt(
             'Estoque do produto %d não encontrado.', [Movement.ProductId]);


         physicalQuantity := Query.FieldByName('QTD_FISICA').AsInteger;
         reservedQuantity := Query.FieldByName('QTD_RESERVADA').AsInteger;
         availableQuantity := PhysicalQuantity - ReservedQuantity;
         Query.Close;

         Movement.BeforeQuantity := PhysicalQuantity;

         Movement.AfterQuantity := physicalQuantity + Movement.Quantity;
         if Movement.&Type = mtOutbound then
         begin
            Movement.AfterQuantity := physicalQuantity - Movement.Quantity;

            if Movement.Quantity > availableQuantity then
               raise EOrderIntegrationInsufficientStockException.CreateFmt(
               'Saldo indisponível. ' + sLineBreak +
               'Quantidade solicitada: %d ' + sLineBreak +
               'Quantidade disponível: %d ',
               [Movement.Quantity, availableQuantity]
             );
         end;

         Query.SQL.Text := SQL_UPD;
         Query.ParamByName('QTDE').AsInteger := Movement.AfterQuantity;
         Query.ParamByName('PRODUTO_ID').AsInteger := Movement.ProductId;
         Query.ExecSQL;

         Query.SQL.Clear;
         Query.Params.Clear;

         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('ID').AsInteger := Movement.Id;
         Query.ParamByName('PRODUTO_ID').AsInteger := Movement.ProductId;
         Query.ParamByName('DATA_HORA').AsDateTime := Movement.DateTime;
         Query.ParamByName('TIPO').AsString := 'ENTRADA';
         if Movement.&Type = mtOutbound then
            Query.ParamByName('TIPO').AsString := 'SAIDA';

         Query.ParamByName('QUANTIDADE').AsInteger := Movement.Quantity;
         Query.ParamByName('MOTIVO').AsString := Movement.Reason;
         Query.ParamByName('FISICO_ANTERIOR').AsInteger := Movement.BeforeQuantity;
         Query.ParamByName('FISICO_POSTERIOR').AsInteger := Movement.AfterQuantity;
         Query.ExecSQL;

         Query.SQL.Clear;
         Query.Params.Clear;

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

constructor TInventoryMovementRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create(connection);
end;

function TInventoryMovementRepository.filterByProductId(const id: Integer): TObjectList<TInventoryMovement>;
const
   SQL_BASE: String = 'select ID, PRODUTO_ID, DATA_HORA, TIPO, QUANTIDADE, MOTIVO, FISICO_ANTERIOR, FISICO_POSTERIOR '+
                     'from MOVIMENTO_ESTOQUE '+
                     'where PRODUTO_ID = :PRODUTO_ID  '+
                     'order by DATA_HORA  ';
var
   Query: TFDQuery;
   Movement: TInventoryMovement;
begin
   Result := nil;
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Query.ParamByName('PRODUTO_ID').AsInteger := id;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TObjectList<TInventoryMovement>.Create;

            Movement := TInventoryMovement.Create;
            Movement.Id := Query.FieldByName('ID').AsInteger;
            Movement.ProductId := Query.FieldByName('PRODUTO_ID').AsInteger;
            Movement.DateTime := Query.FieldByName('DATA_HORA').AsDateTime;
            Movement.&Type := TMovementType.mtInbound;
            if Query.FieldByName('TIPO').AsString = 'SAIDA' then
               Movement.&Type := TMovementType.mtOutbound;

            Movement.Quantity := Query.FieldByName('QUANTIDADE').AsInteger;
            Movement.BeforeQuantity := Query.FieldByName('FISICO_ANTERIOR').AsInteger;
            Movement.AfterQuantity := Query.FieldByName('FISICO_POSTERIOR').AsInteger;
            Movement.Reason := Query.FieldByName('MOTIVO').AsString;
            Result.Add(Movement);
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

function TInventoryMovementRepository.getId: Integer;
const
   SQL_BASE: String = 'SELECT GEN_ID(GEN_MOVIMENTO, 1) AS ID FROM RDB$DATABASE';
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

end.
