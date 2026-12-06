unit App.Interfaces.CustomerRepository;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.Customer;
{$ENDREGION}
type
   ICustomerRepository = interface
   ['{5A267FDE-2BC9-4A3D-A85E-0312D31194E6}']

      function search(const id, portalCode: integer; const name: string): TObjectList<TCustomer>;
      procedure add(Customer: TCustomer);
      procedure delete(const id: integer);
      procedure update(const Customer: TCustomer);
      function getById(const id: integer): TCustomer;
      function getByPortalId(const Customer: TCustomer; const portalId: integer = 0): TCustomer;
   end;
implementation

end.
