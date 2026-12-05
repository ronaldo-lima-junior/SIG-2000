unit App.Interfaces.CustomerService;

interface

{$REGION 'Uses'}
uses
   App.Entities.Customer,
   Generics.Collections;
{$ENDREGION}

type
   ICustomerService = interface
   ['{9232047E-E36A-4DC9-B076-ECED2E0E4F66}']

      function search(const id, portalCode: Integer; const name: string): TObjectList<TCustomer>;
      procedure delete(const id: Integer);
      procedure add(Customer: TCustomer);
      procedure update(const Customer: TCustomer);
   end;
implementation

end.
