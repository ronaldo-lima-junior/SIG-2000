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
   Infrastructure.Service.Product;
{$ENDREGION}

type
   TAppCompositionRoot = class
   private
      class var FConnection: IDatabaseConnection;
   public
      class procedure initialize;

      class function createCustomerService: ICustomerService;
      class function createProductService: IProductService;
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
