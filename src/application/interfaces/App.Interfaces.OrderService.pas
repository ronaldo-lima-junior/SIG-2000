unit App.Interfaces.OrderService;

interface

{$REGION 'Uses'}
uses
   App.Entities.Order,
   Generics.Collections;
{$ENDREGION}

type
   IOrderService = interface
   ['{F76DCA86-4671-4AF5-B027-E0C34A1A459B}']

      function search(const id, portalId, customerId: integer; const customerName: String): TObjectList<TOrder>;
      function getById(const id: Integer): TOrder;
   end;

implementation

end.
