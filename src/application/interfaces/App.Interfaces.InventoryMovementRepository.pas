unit App.Interfaces.InventoryMovementRepository;

interface
{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.InventoryMovement;
{$ENDREGION}

type
   IInventoryMovementRepository = interface
   ['{201A9BC1-0DCD-4E29-B14A-FC27EBE007BA}']
      function filterByProductId(const id: integer): TObjectList<TInventoryMovement>;
      procedure add(Movement: TInventoryMovement);
   end;

implementation

end.
