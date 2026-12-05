unit Infrastructure.Service.Product;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.ProductRepository,
   App.Interfaces.ProductService,
   App.Entities.Product,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons;
{$ENDREGION}

type
   TProductService = class(TInterfacedObject, IProductService)
   private
      FRepository: IProductRepository;
   public
      constructor Create(const repository: IProductRepository);
      function search(const id, portalCode: Integer; const description: string): TObjectList<TProduct>;
      procedure delete(const id: integer);
      procedure add(Product: TProduct);
      procedure update(const Product: TProduct);
   end;

implementation

{ TProductService }

procedure TProductService.add(Product: TProduct);
var
   LProduct: TProduct;
begin
   LProduct := nil;
   try
      if Product.PortalId = 0 then
         raise Exception.CreateFmt(ERR_INV_FLD, ['código de portal']);

      if Product.Description.IsEmpty then
         raise Exception.CreateFmt(ERR_INV_FLD, ['nome']);

      LProduct := FRepository.getByPortalId(Product);

      if Assigned(LProduct) then
         raise Exception.Create(Format(ERR_INV_PORTAL_ID, [Product.PortalId]));

      FRepository.add(Product);
   finally
      if Assigned(LProduct) then
         FreeAndNil(LProduct);

   end;
end;


constructor TProductService.Create(const repository: IProductRepository);
begin
   inherited Create;

   FRepository := repository;
end;

procedure TProductService.delete(const id: integer);
begin
   FRepository.delete(id);
end;

function TProductService.search(const id, portalCode: Integer;
  const description: string): TObjectList<TProduct>;
begin
   Result := FRepository.search(id, portalCode, description);
end;

procedure TProductService.update(const Product: TProduct);
var
   LProduct: TProduct;
begin
   LProduct := nil;
   try
      if Product.PortalId = 0 then
         raise Exception.CreateFmt(ERR_INV_FLD, ['código de portal']);

      if Product.Description.IsEmpty then
         raise Exception.CreateFmt(ERR_INV_FLD, ['nome']);

      LProduct := FRepository.getByPortalId(Product);

      if Assigned(LProduct) then
         raise Exception.Create(Format(ERR_INV_PORTAL_ID, [Product.PortalId]));

      FRepository.update(Product);

   finally
      if Assigned(LProduct) then
         FreeAndNil(LProduct);

   end;
end;

end.
