unit App.Interfaces.OrderIntegrationService;

interface

{$REGION 'Uses'}
uses
   App.Entities.Order.Integration,
   Generics.Collections;
{$ENDREGION}

type
   IOrderIntegrationService = interface
   ['{6E5C26ED-B308-4B8A-B7C5-B31B7A6861A9}']

      function getAll: TObjectList<TOrderIntegration>;
      function getById(const id: Integer): TOrderIntegration;
      procedure add(Integration: TOrderIntegration);
      procedure update(const Integration: TOrderIntegration);
      procedure importOrder(const portalId: Integer; const originId: integer = 0;
         const registerCustomer: boolean = false);
   end;

implementation

end.
