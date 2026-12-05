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
   Math;
{$ENDREGION}

type
   TInventoryMovementRepository = class(TDefaultRepository, IInventoryMovementRepository)
   private
      function getId: Integer;
   public
      procedure add(Movement: TInventoryMovement);
      function getAllByProductId(const id: Integer): TObjectList<TInventoryMovement>;

      constructor Create(const connection: IDatabaseConnection);
   end;

implementation

{ TInventoryMovement }

procedure TInventoryMovementRepository.add(Movement: TInventoryMovement);
const
   SQL_BASE: String = 'insert into MOVIMENTO_ESTOQUE (ID, PRODUTO_ID, DATA_HORA, TIPO, QUANTIDADE, MOTIVO, FISICO_ANTERIOR, FISICO_POSTERIOR) '+
                     'values (:ID, :PRODUTO_ID, :DATA_HORA, :TIPO, :QUANTIDADE, :MOTIVO, :FISICO_ANTERIOR, :FISICO_POSTERIOR)  ';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         Movement.Id := getId;
         Query.ParamByName('ID').AsInteger := Movement.Id;
         Query.ParamByName('PRODUTO_ID').AsInteger := Movement.ProductId;
         Query.ParamByName('DATA_HORA').AsDateTime := Movement.DateTime;
         Query.ParamByName('TIPO').AsString := IfThen(Movement.&Type = mtInbound, 'ENTRADA', 'SAIDA');
         Query.ParamByName('QUANTIDADE').AsInteger := Movement.Quantity;
         Query.ParamByName('MOTIVO').AsString := Movement.Reason;
         Query.ParamByName('FISICO_ANTERIOR').AsInteger := Movement.BeforeQuantity;
         Query.ParamByName('FISICO_POSTERIOR').AsString := Movement.AfterQuantity;
         Query.ExecSQL;
         Query.Connection.Commit;
      except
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

function TInventoryMovementRepository.getAllByProductId(const id: Integer): TObjectList<TInventoryMovement>;
const
   SQL_BASE: String = 'select ID, PRODUTO_ID, DATA_HORA, TIPO, QUANTIDADE, MOTIVO, FISICO_ANTERIOR, '+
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
   SQL_BASE: String = 'select (max(ID) + 1) ID from MOVIMENTO_ESTOQUE';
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
