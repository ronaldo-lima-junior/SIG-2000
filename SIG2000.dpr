program SIG2000;

{$REGION 'Uses'}
uses
  Vcl.Forms,
  FireDAC.VCLUI.Wait,
  Client.Form.Main in 'src\client\Client.Form.Main.pas' {frmMain},
  Infrastructure.Config.App in 'src\infrastructure\config\Infrastructure.Config.App.pas',
  Utils.Support in 'src\utils\support\Utils.Support.pas',
  System.SysUtils,
  Vcl.Dialogs,
  UITypes,
  Client.Form.Default in 'src\client\defaults\Client.Form.Default.pas' {frmDefault},
  Infrastructure.Database.Factory in 'src\infrastructure\database\Infrastructure.Database.Factory.pas',
  Client.Form.Customers in 'src\client\Client.Form.Customers.pas' {frmCustomers},
  App.Interfaces.CustomerRepository in 'src\application\interfaces\App.Interfaces.CustomerRepository.pas',
  Infrastructure.Repository.Customer in 'src\infrastructure\repositories\Infrastructure.Repository.Customer.pas',
  DatabaseConnection in 'src\infrastructure\database\DatabaseConnection.pas',
  App.Interfaces.DatabaseConnection in 'src\application\interfaces\App.Interfaces.DatabaseConnection.pas',
  Infrastructure.Repository.Default in 'src\infrastructure\repositories\Infrastructure.Repository.Default.pas',
  App.Interfaces.CustomerService in 'src\application\interfaces\App.Interfaces.CustomerService.pas',
  Infrastructure.Service.Customer in 'src\infrastructure\services\Infrastructure.Service.Customer.pas',
  App.Root.Composition in 'src\application\App.Root.Composition.pas',
  App.Entities.Customer in 'src\application\entities\App.Entities.Customer.pas',
  App.FormFactory in 'src\application\App.FormFactory.pas',
  Utils.Cons in 'src\utils\Utils.Cons.pas',
  Client.Form.Products in 'src\client\Client.Form.Products.pas' {frmProducts},
  App.Entities.Product in 'src\application\entities\App.Entities.Product.pas',
  App.Interfaces.ProductService in 'src\application\interfaces\App.Interfaces.ProductService.pas',
  Infrastructure.Service.Product in 'src\infrastructure\services\Infrastructure.Service.Product.pas',
  App.Interfaces.ProductRepository in 'src\application\interfaces\App.Interfaces.ProductRepository.pas',
  Infrastructure.Repository.Product in 'src\infrastructure\repositories\Infrastructure.Repository.Product.pas',
  App.Interfaces.InventoryMovementRepository in 'src\application\interfaces\App.Interfaces.InventoryMovementRepository.pas',
  App.Entities.InventoryMovement in 'src\application\entities\App.Entities.InventoryMovement.pas',
  Infrastructure.Repository.InventoryMovement in 'src\infrastructure\repositories\Infrastructure.Repository.InventoryMovement.pas',
  Infrastructure.Service.InventoryMovement in 'src\infrastructure\services\Infrastructure.Service.InventoryMovement.pas',
  App.Interfaces.InventoryMovementService in 'src\application\interfaces\App.Interfaces.InventoryMovementService.pas',
  Client.Form.Orders.Integration in 'src\client\Client.Form.Orders.Integration.pas' {frmOrdersIntegration},
  App.Entities.Order.Integration in 'src\application\entities\App.Entities.Order.Integration.pas',
  App.Interfaces.OrderIntegrationRepository in 'src\application\interfaces\App.Interfaces.OrderIntegrationRepository.pas',
  Infrastructure.Repository.Order.Integration in 'src\infrastructure\repositories\Infrastructure.Repository.Order.Integration.pas',
  Infrastructure.Service.Order.Integration in 'src\infrastructure\services\Infrastructure.Service.Order.Integration.pas',
  App.Interfaces.OrderIntegrationService in 'src\application\interfaces\App.Interfaces.OrderIntegrationService.pas',
  App.Interfaces.OrderProvider in 'src\application\interfaces\providers\App.Interfaces.OrderProvider.pas',
  App.Entities.Order.Provider in 'src\application\entities\App.Entities.Order.Provider.pas',
  Infrastructure.Providers.DummyJson in 'src\infrastructure\providers\order\Infrastructure.Providers.DummyJson.pas',
  App.Exceptions.OrderProvider in 'src\application\exceptions\App.Exceptions.OrderProvider.pas',
  App.Exceptions.OrderIntegration in 'src\application\exceptions\App.Exceptions.OrderIntegration.pas',
  App.Entities.Order in 'src\application\entities\App.Entities.Order.pas',
  App.Interfaces.OrderRepository in 'src\application\interfaces\App.Interfaces.OrderRepository.pas',
  Infrastructure.Repository.Order in 'src\infrastructure\repositories\Infrastructure.Repository.Order.pas',
  App.Entities.Customer.Provider in 'src\application\entities\App.Entities.Customer.Provider.pas',
  Client.Form.Orders in 'src\client\Client.Form.Orders.pas' {frmOrders},
  App.Interfaces.OrderService in 'src\application\interfaces\App.Interfaces.OrderService.pas',
  Infrastructure.Service.Order in 'src\infrastructure\services\Infrastructure.Service.Order.pas';

{$ENDREGION}

{$R *.res}

begin
{$IFDEF DEBUG}
   ReportMemoryLeaksOnShutdown := true;
{$ENDIF}
   Application.Initialize;
   Application.MainFormOnTaskbar := True;
   Application.Title := 'SIG 2000 - Importação de pedidos';

   if not FileExists(IncludeTrailingPathDelimiter(
       ExtractFilePath(ParamStr(0))
     ) + 'app.ini') then
   begin
      MessageDlg(
         'Arquivo app.ini não encontrado.' + sLineBreak +
         'Copie config/app.ini.example para app.ini e ajuste os dados.',
         mtError,
         [mbOK],
         0
      );

      Exit;
   end;

   TAppCompositionRoot.initialize;
   Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
