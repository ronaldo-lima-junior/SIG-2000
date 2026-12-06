unit Infrastructure.Repository.Customer;

interface

{$REGION 'uses'}
uses
   Infrastructure.Repository.Default,
   App.Interfaces.CustomerRepository,
   App.Interfaces.DatabaseConnection,
   Generics.Collections,
   FireDAC.Comp.Client,
   SysUtils,
   App.Entities.Customer,
   StrUtils,
   FireDAC.Stan.Param;
{$ENDREGION}

type
   TCustomerRepository = class(TDefaultRepository, ICustomerRepository)
   private
      function getId: integer;
   public
      procedure add(Customer: TCustomer);
      procedure delete(const id: integer);
      function getById(const id: Integer): TCustomer;
      function search(const id, portalCode: Integer; const name: string): TObjectList<TCustomer>;
      procedure update(const Customer: TCustomer);
      function getByPortalId(const Customer: TCustomer; const portalId: integer = 0): TCustomer;

      constructor Create(const connection: IDatabaseConnection);
   end;
implementation

{ TCustomerRepository }

procedure TCustomerRepository.add(Customer: TCustomer);
const
   SQL_BASE: String = 'insert into CLIENTE (ID, COD_PORTAL, NOME) values (:ID, :COD_PORTAL, :NOME)';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      try
         Query := NewQuery;
         Query.Connection.StartTransaction;
         Query.SQL.Text := SQL_BASE;
         Customer.Id := getId;
         Query.ParamByName('ID').AsInteger := Customer.Id;
         Query.ParamByName('COD_PORTAL').AsInteger := Customer.PortalId;
         Query.ParamByName('NOME').AsString := Customer.Name;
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

constructor TCustomerRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create(connection);
end;

procedure TCustomerRepository.delete(const id: integer);
const
   SQL_BASE: String = 'delete from CLIENTE where ID = :ID';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      Query := NewQuery;
      Query.Connection.StartTransaction;
      Query.SQL.Text := SQL_BASE;
      Query.ParamByName('ID').AsInteger := id;
      Query.ExecSQL;
      Query.Connection.Commit;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

function TCustomerRepository.getById(const id: Integer): TCustomer;
begin
   Result := nil;
end;

function TCustomerRepository.getByPortalId(const Customer: TCustomer;
   const portalId: integer): TCustomer;
const
   SQL_BASE: string = 'select first 1 ID, COD_PORTAL, NOME from CLIENTE where COD_PORTAL = :COD_PORTAL and ID <> :ID';
var
   Query: TFDQuery;
   vPortalId, id: Integer;
begin
   Query := nil;
   Result := nil;
   try
      try
         Query := NewQuery;
         Query.SQL.Text := SQL_BASE;
         vPortalId := portalId;
         id := 0;
         if Assigned(Customer) then
         begin
            id := Customer.Id;
            vPortalId := Customer.PortalId;
         end;

         Query.ParamByName('COD_PORTAL').AsInteger := vPortalId;
         Query.ParamByName('ID').AsInteger := id;
         Query.Open;
         while not Query.Eof do
         begin
            if not Assigned(Result) then
               Result := TCustomer.Create;

            Result.Id := Query.FieldByName('ID').AsInteger;
            Result.Name := Query.FieldByName('NOME').AsString;
            Result.PortalId := Query.FieldByName('COD_PORTAL').AsInteger;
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

function TCustomerRepository.getId: integer;
const
   SQL_BASE: String = 'select (coalesce(max(ID), 0) + 1) ID from CLIENTE';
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

function TCustomerRepository.search(const id, portalCode: Integer;
  const name: string): TObjectList<TCustomer>;
const
   SQL_BASE: string = 'select ID, COD_PORTAL, NOME from CLIENTE %s order by NOME';
var
   Query: TFDQuery;
   sql, filter: string;
   Customer: TCustomer;
begin
   Result := TObjectList<TCustomer>.Create;
   Query := nil;
   try
      try
         Query := NewQuery;
         if id <> 0 then
            filter := Format('where ID = %d ', [id]);

         if portalCode <> 0 then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' COD_PORTAL = %d ', [portalCode]);

         if not name.IsEmpty then
            filter := Ifthen(filter.IsEmpty, 'where', 'and') + Format(' UPPER(NOME) containing ''%s'' ', [name.ToUpper]);

         sql := Format(SQL_BASE, [filter]);
         Query.SQL.Text := sql;
         Query.Open;
         while not Query.Eof do
         begin
            Customer := TCustomer.Create;
            Customer.Id := Query.FieldByName('ID').AsInteger;
            Customer.Name := Query.FieldByName('NOME').AsString;
            Customer.PortalId := Query.FieldByName('COD_PORTAL').AsInteger;
            Result.Add(Customer);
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

procedure TCustomerRepository.update(const Customer: TCustomer);
const
   SQL_BASE: String = 'update CLIENTE set COD_PORTAL = :COD_PORTAL, NOME = :NOME where ID = :ID';
var
   Query: TFDQuery;
begin
   Query := nil;
   try
      Query := NewQuery;
      Query.Connection.StartTransaction;
      Query.SQL.Text := SQL_BASE;
      Query.ParamByName('COD_PORTAL').AsInteger := Customer.PortalId;
      Query.ParamByName('NOME').AsString := Customer.Name;
      Query.ParamByName('ID').AsInteger := Customer.Id;
      Query.ExecSQL;
      Query.Connection.Commit;
   finally
      if Assigned(Query) then
         FreeAndNil(Query);

   end;
end;

end.
