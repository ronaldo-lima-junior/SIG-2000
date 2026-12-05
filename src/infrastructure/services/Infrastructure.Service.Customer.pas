unit Infrastructure.Service.Customer;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.CustomerRepository,
   App.Interfaces.CustomerService,
   App.Entities.Customer,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons;
{$ENDREGION}

type
   TCustomerService = class(TInterfacedObject, ICustomerService)
   private
      FRepository: ICustomerRepository;
   public
      constructor Create(const repository: ICustomerRepository);
      function search(const id, portalCode: Integer; const name: string): TObjectList<TCustomer>;
      procedure delete(const id: Integer);
      procedure add(Customer: TCustomer);
      procedure update(const Customer: TCustomer);
   end;
implementation

{ TCustomerService }

procedure TCustomerService.add(Customer: TCustomer);
var
   LCustomer: TCustomer;
begin
   LCustomer := nil;
   try
      if Customer.PortalId = 0 then
         raise Exception.CreateFmt(ERR_INV_FLD, ['código de portal']);

      if Customer.Name.IsEmpty then
         raise Exception.CreateFmt(ERR_INV_FLD, ['nome']);

      LCustomer := FRepository.getByPortalId(Customer);

      if Assigned(LCustomer) then
         raise Exception.Create(Format(ERR_INV_PORTAL_ID, [Customer.PortalId]));

      FRepository.add(Customer);

   finally
      if Assigned(LCustomer) then
         FreeAndNil(LCustomer);

   end;
end;

constructor TCustomerService.Create(const repository: ICustomerRepository);
begin
   inherited Create;

   FRepository := repository;
end;

procedure TCustomerService.delete(const id: Integer);
begin
   FRepository.delete(id);
end;

function TCustomerService.search(const id, portalCode: Integer;
  const name: string): TObjectList<TCustomer>;
begin
   Result := FRepository.search(id, portalCode, name);
end;

procedure TCustomerService.update(const Customer: TCustomer);
var
   LCustomer: TCustomer;
begin
   LCustomer := nil;
   try
      try
         if Customer.PortalId = 0 then
            raise Exception.CreateFmt(ERR_INV_FLD, ['código de portal']);

         if Customer.Name.IsEmpty then
            raise Exception.CreateFmt(ERR_INV_FLD, ['nome']);

         LCustomer := FRepository.getByPortalId(Customer);
         if Assigned(LCustomer) then
            raise Exception.Create(Format(ERR_INV_PORTAL_ID, [Customer.PortalId]));

         FRepository.update(Customer);
      except
         raise;
      end;
   finally
      if Assigned(LCustomer) then
         FreeAndNil(LCustomer);

   end;
end;

end.
