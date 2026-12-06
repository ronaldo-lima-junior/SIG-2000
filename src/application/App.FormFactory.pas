unit App.FormFactory;

interface

{$REGION 'Uses'}
uses
   Forms,
   App.Root.Composition,
   Client.Form.Customers,
   Client.Form.Products,
   Client.Form.Orders.Integration,
   Client.Form.Orders;
{$ENDREGION}

type
   TFormFactory = class
   private
      class function FindForm(AFormClass: TFormClass): TForm;
   public
      class procedure OpenCustomers;
      class procedure OpenProducts;
      class procedure OpenOrdersIntegrations;
      class procedure OpenOrders;
   end;
implementation

{ TFormFactory }

class function TFormFactory.FindForm(AFormClass: TFormClass): TForm;
var
   I: Integer;
begin
   Result := nil;

   for I := 0 to Screen.FormCount - 1 do
   begin
      if Screen.Forms[I].ClassType = AFormClass then
      begin
         Result := Screen.Forms[I];
         Exit;
      end;
   end;
end;

class procedure TFormFactory.OpenCustomers;
var
   Form: TfrmCustomers;
begin
   Form := TfrmCustomers(FindForm(TfrmCustomers));
   if Assigned(Form) then
   begin
      Form.Show;
      Form.BringToFront;
      Exit;
   end;

   Form := TfrmCustomers.Create(TAppCompositionRoot.createCustomerService);

   Form.Show;
   Form.BringToFront;
end;

class procedure TFormFactory.OpenOrders;
var
   Form: TfrmOrders;
begin
   Form := TfrmOrders(FindForm(TfrmOrders));

   if Assigned(Form) then
   begin
      Form.Show;
      Form.BringToFront;
      Exit;
   end;

   Form := TfrmOrders.Create(TAppCompositionRoot.createOrderService);

   Form.Show;
   Form.BringToFront;
end;

class procedure TFormFactory.OpenOrdersIntegrations;
var
   Form: TfrmOrdersIntegration;
begin
   Form := TfrmOrdersIntegration(FindForm(TfrmOrdersIntegration));

   if Assigned(Form) then
   begin
      Form.Show;
      Form.BringToFront;
      Exit;
   end;

   Form := TfrmOrdersIntegration.Create(TAppCompositionRoot.createOrderIntegrationService);

   Form.Show;
   Form.BringToFront;
end;

class procedure TFormFactory.OpenProducts;
var
   Form: TfrmProducts;
begin
   Form := TfrmProducts(FindForm(TfrmProducts));

   if Assigned(Form) then
   begin
      Form.Show;
      Form.BringToFront;
      Exit;
   end;

   Form := TfrmProducts.Create(TAppCompositionRoot.createProductService, TAppCompositionRoot.createInventoryMovement);

   Form.Show;
   Form.BringToFront;
end;

end.
