unit App.FormFactory;

interface

{$REGION 'Uses'}
uses
   Forms,
   App.Root.Composition,
   Client.Form.Customers,
   Client.Form.Products;
{$ENDREGION}

type
   TFormFactory = class
   public
      class procedure OpenCustomers;
      class procedure OpenProducts;
   end;
implementation

{ TFormFactory }

class procedure TFormFactory.OpenCustomers;
var
   Form: TfrmCustomers;
begin
   Form := TfrmCustomers.Create(TAppCompositionRoot.createCustomerService);

   Form.Show;
   Form.BringToFront;
end;

class procedure TFormFactory.OpenProducts;
var
   Form: TfrmProducts;
begin
   Form := TfrmProducts.Create(TAppCompositionRoot.createProductService, TAppCompositionRoot.createInventoryMovement);

   Form.Show;
   Form.BringToFront;
end;

end.
