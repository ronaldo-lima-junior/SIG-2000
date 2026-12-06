unit App.FormFactory;

interface

{$REGION 'Uses'}
uses
   Forms,
   App.Root.Composition,
   Client.Form.Customers,
   Client.Form.Products,
   Client.Form.Orders.Integration;
{$ENDREGION}

type
   TFormFactory = class
   public
      class procedure OpenCustomers;
      class procedure OpenProducts;
      class procedure OpenOrdersIntegrations;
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

class procedure TFormFactory.OpenOrdersIntegrations;
var
   Form: TfrmOrdersIntegration;
begin
   Form := TfrmOrdersIntegration.Create(TAppCompositionRoot.createOrderIntegrationService);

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
