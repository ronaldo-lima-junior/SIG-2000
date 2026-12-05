unit App.Interfaces.InventoryMovementService;

interface

{$REGION 'Uses'}
uses
   App.Entities.InventoryMovement,
   Generics.Collections;
{$ENDREGION}

type
   IInventoryMovementService = interface
   ['{B9DA5D72-7E1E-40BB-9AFB-9B6EE8B84DE2}']
      function filterByProductId(const id: integer): TObjectList<TInventoryMovement>;
      procedure add(Movement: TInventoryMovement);
   end;

implementation

end.
