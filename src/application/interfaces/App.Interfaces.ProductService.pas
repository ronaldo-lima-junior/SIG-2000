unit App.Interfaces.ProductService;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   App.Entities.Product;
{$ENDREGION}


type
   IProductService = interface
   ['{084E9D56-063B-45FA-BA4A-F231701A59AB}']

      function search(const id, portalCode: Integer; const description: string): TObjectList<TProduct>;
      procedure delete(const id: integer);
      procedure add(Product: TProduct);
      procedure update(const Product: TProduct);
   end;

implementation

end.
