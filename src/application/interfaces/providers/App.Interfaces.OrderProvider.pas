unit App.Interfaces.OrderProvider;

interface

{$REGION 'Uses'}
uses
   App.Entities.Order.Provider;
{$ENDREGION}

type
   IOrderProvider = interface
   ['{08684ACE-790E-48F5-A25C-6019EF16FD87}']
      function getOrder(const portalId: Integer): TOrderProvider;
   end;

implementation

end.
