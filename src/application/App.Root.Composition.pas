unit App.Root.Composition;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.DatabaseConnection,
   App.Interfaces.CustomerService,
   Infrastructure.Service.Customer,
   App.Interfaces.CustomerRepository,
   Infrastructure.Repository.Customer,
   SysUtils,
   Infrastructure.Config.App,
   DatabaseConnection,
   App.Interfaces.ProductService,
   App.Interfaces.ProductRepository,
   Infrastructure.Repository.Product,
   Infrastructure.Service.Product,
   App.Interfaces.InventoryMovementService,
   App.Interfaces.InventoryMovementRepository,
   Infrastructure.Repository.InventoryMovement,
   Infrastructure.Service.InventoryMovement;
{$ENDREGION}

type
   TAppCompositionRoot = class
   private
      class var FConnection: IDatabaseConnection;
   public
      class procedure initialize;

      class function createCustomerService: ICustomerService;
      class function createProductService: IProductService;
      class function createInventoryMovement: IInventoryMovementService;
   end;
implementation

{ TAppCompositionRoot }

class function TAppCompositionRoot.createCustomerService: ICustomerService;
var
   Repository: ICustomerRepository;
begin
   Repository := TCustomerRepository.Create(FConnection);

   Result := TCustomerService.Create(Repository);
end;

class function TAppCompositionRoot.createInventoryMovement: IInventoryMovementService;
var
   Repository: IInventoryMovementRepository;
   ProductRepository: IProductRepository;
begin
   Repository := TInventoryMovementRepository.Create(FConnection);
   ProductRepository := TProductRepository.Create(FConnection);

   Result := TInventoryMovementService.Create(Repository, ProductRepository);
end;

class function TAppCompositionRoot.createProductService: IProductService;
var
   Repository: IProductRepository;
begin
   Repository := TProductRepository.Create(FConnection);

   Result := TProductService.Create(Repository);
end;

class procedure TAppCompositionRoot.initialize;
var
   Config: TAppConfig;
begin
   try
      Config := TAppConfig.LoadFromFile(ExtractFilePath(ParamStr(0)) + 'app.ini');

      FConnection := TDatabaseConnection.Create(Config);
   finally
      if Assigned(Config) then
         FreeAndNil(Config);

   end;
end;

end.
