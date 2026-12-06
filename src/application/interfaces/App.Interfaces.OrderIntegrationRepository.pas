unit App.Interfaces.OrderIntegrationRepository;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.Order.Integration;
{$ENDREGION}

type
   IOrderIntegrationRepository = interface
   ['{41BF6D50-E2B4-4BF6-A54A-B76C0171606E}']
      function getAll: TObjectList<TOrderIntegration>;
      function getById(const id: Integer): TOrderIntegration;
      procedure add(Integration: TOrderIntegration);
      procedure update(const Integration: TOrderIntegration);
   end;

implementation

end.
