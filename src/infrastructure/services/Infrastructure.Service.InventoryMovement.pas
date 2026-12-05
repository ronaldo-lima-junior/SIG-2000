unit Infrastructure.Service.InventoryMovement;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.InventoryMovementRepository,
   App.Interfaces.InventoryMovementService,
   App.Entities.InventoryMovement,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons,
   App.Interfaces.ProductRepository,
   App.Entities.Product,
   Math,
   StrUtils;
{$ENDREGION}

type
   TInventoryMovementService = class(TInterfacedObject, IInventoryMovementService)
   private
      FRepository: IInventoryMovementRepository;
      FProductRepository: IProductRepository;
   public
      function filterByProductId(const id: integer): TObjectList<TInventoryMovement>;
      procedure add(Movement: TInventoryMovement);

      constructor Create(const repository: IInventoryMovementRepository; const productRepository: IProductRepository);
   end;

implementation

{ TInventoryMovementService }

procedure TInventoryMovementService.add(Movement: TInventoryMovement);
var
   Product: TProduct;
begin
   Product := nil;
   try
      try
         if Movement.Reason.IsEmpty then
            raise Exception.Create('Motivo da movimentação não informada');

         if Movement.Quantity <= 0 then
            raise Exception.Create('Quantidade inválida');

         Product := FProductRepository.getById(Movement.ProductId);
         if not Assigned(Product) then
            raise Exception.CreateFmt('Dados do produto [%d] não encontrados na base de dados', [Movement.ProductId]);

         if (Movement.&Type = mtOutbound) and (Movement.Quantity > Product.AvailableQuantity) then
            raise Exception.CreateFmt('Saldo indisponível' + sLineBreak + 'Qtde. solicitada: %d' + sLineBreak + 'Qtde. disponível: %d',
               [Movement.Quantity, Product.AvailableQuantity]);

         Movement.BeforeQuantity := Product.Quantity;
         Movement.AfterQuantity := Product.Quantity + (IfThen(Movement.&Type = mtInbound, Movement.Quantity, (Movement.Quantity * -1)));
         FRepository.add(Movement);
      except
         raise;
      end;
   finally
      if Assigned(Product) then
         FreeAndNil(Product);

   end;
end;

constructor TInventoryMovementService.Create(const repository: IInventoryMovementRepository;
   const productRepository: IProductRepository);
begin
   inherited Create;

   FRepository := repository;
   FProductRepository := productRepository;
end;

function TInventoryMovementService.filterByProductId(const id: integer): TObjectList<TInventoryMovement>;
begin
   Result := FRepository.filterByProductId(id);
end;

end.
