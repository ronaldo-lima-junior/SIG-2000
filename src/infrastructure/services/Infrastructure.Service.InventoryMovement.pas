unit Infrastructure.Service.InventoryMovement;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.InventoryMovementRepository,
   App.Interfaces.InventoryMovementService,
   App.Entities.InventoryMovement,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons;
{$ENDREGION}

type
   TInventoryMovementService = class(TInterfacedObject, IInventoryMovementService)
   private
      FRepository: IInventoryMovementRepository;
   public
      function getAllByProductId(const id: integer): TObjectList<TInventoryMovement>;
      procedure add(Movement: TInventoryMovement);

      constructor Create(const repository: IInventoryMovementRepository);
   end;

implementation

{ TInventoryMovementService }

procedure TInventoryMovementService.add(Movement: TInventoryMovement);
begin
   FRepository.add(Movement);
end;

constructor TInventoryMovementService.Create(const repository: IInventoryMovementRepository);
begin
   inherited Create;

   FRepository := repository;
end;

function TInventoryMovementService.getAllByProductId(const id: integer): TObjectList<TInventoryMovement>;
begin
   Result := FRepository.getAllByProductId(id);
end;

end.
