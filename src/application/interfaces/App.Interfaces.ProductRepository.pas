unit App.Interfaces.ProductRepository;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.Product;
{$ENDREGION}

type
   IProductRepository = interface
   ['{69A4535A-A028-4227-90A1-9E39EC7630F7}']

      function search(const id, portalCode: integer; const description: string): TObjectList<TProduct>;
      procedure delete(const id: integer);
      procedure add(Product: TProduct);
      procedure update(const Product: TProduct);
      function getByPortalId(const Product: TProduct; const portalId: Integer = 0): TProduct;
      function getById(const id: Integer): TProduct;
   end;

implementation

end.
