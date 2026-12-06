unit App.Interfaces.OrderRepository;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.Order;
{$ENDREGION}

type
   IOrderRepository = interface
   ['{CE159807-8276-44AF-832C-8F29807E8347}']

      procedure add(Order: TOrder);
      function getByPortalId(const portalId: Integer): TOrder;
   end;

implementation

end.
