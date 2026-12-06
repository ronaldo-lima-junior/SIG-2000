unit Infrastructure.Service.Order;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.OrderRepository,
   App.Interfaces.OrderService,
   App.Entities.Order,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons;
{$ENDREGION}

type
   TOrderService = class(TInterfacedObject, IOrderService)
   private
      FRepository: IOrderRepository;
   public
      function search(const id, portalId, customerId: integer; const customerName: String): TObjectList<TOrder>;
      function getById(const id: Integer): TOrder;

      constructor Create(const repository: IOrderRepository);
   end;

implementation

{ TOrderService }

constructor TOrderService.Create(const repository: IOrderRepository);
begin
   inherited Create;

   FRepository := repository;
end;

function TOrderService.getById(const id: Integer): TOrder;
begin
   Result := FRepository.getById(id);
end;

function TOrderService.search(const id, portalId, customerId: integer;
  const customerName: String): TObjectList<TOrder>;
begin
   Result := FRepository.search(id, portalId, customerId, customerName);
end;

end.
