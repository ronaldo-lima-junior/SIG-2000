unit Infrastructure.Service.Order.Integration;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.OrderIntegrationRepository,
   App.Interfaces.OrderIntegrationService,
   App.Entities.Order.Integration,
   Generics.Collections,
   System.SysUtils,
   Utils.Cons,
   App.Interfaces.OrderProvider,
   App.Entities.Order.Provider,
   App.Exceptions.OrderProvider,
   App.Exceptions.OrderIntegration,
   App.Interfaces.ProductRepository,
   App.Interfaces.CustomerRepository;
{$ENDREGION}

type
   TOrderIntegrationService = class(TInterfacedObject, IOrderIntegrationService)
   private
      FRepository: IOrderIntegrationRepository;
      FProductRepository: IProductRepository;
      FCustomerRepository: ICustomerRepository;
      FOrderProvider: IOrderProvider;
   public
      constructor Create(const repository: IOrderIntegrationRepository;
         const orderProvider: IOrderProvider;
         const productRepository: IProductRepository;
         const customerRepository: ICustomerRepository);

      function getAll: TObjectList<TOrderIntegration>;
      function getById(const id: Integer): TOrderIntegration;
      procedure add(Integration: TOrderIntegration);
      procedure update(const Integration: TOrderIntegration);
      procedure importOrder(const portalId: Integer);
   end;

implementation

{ TOrderIntegrationService }

procedure TOrderIntegrationService.add(Integration: TOrderIntegration);
begin
   FRepository.add(Integration);
end;

constructor TOrderIntegrationService.Create(const repository: IOrderIntegrationRepository;
   const orderProvider: IOrderProvider; const productRepository: IProductRepository;
      const customerRepository: ICustomerRepository);
begin
   inherited Create;

   FRepository := repository;
   FProductRepository := productRepository;
   FCustomerRepository := customerRepository;
   FOrderProvider := orderProvider;
end;

function TOrderIntegrationService.getAll: TObjectList<TOrderIntegration>;
begin
   Result := FRepository.getAll;
end;

function TOrderIntegrationService.getById(const id: Integer): TOrderIntegration;
begin
   Result := FRepository.getById(id);
end;

procedure TOrderIntegrationService.importOrder(const portalId: Integer);
var
   OrderProvider: TOrderProvider;
   Integration: TOrderIntegration;

   procedure finalizeAttempt(const Status: TIntegrationStatus; const message: string);
   begin
      Integration.&End := now;
      Integration.Message := message;
      Integration.Status := status;
      update(Integration);
   end;
begin
   OrderProvider := nil;
   Integration := nil;
   try
      try
         Integration := TOrderIntegration.Create;
         Integration.PortalId := portalId;
         Integration.Start := now;
         Integration.Status := siInProgress;
         Integration.Message := 'Importação do pedido em andamento';
         add(Integration);
         OrderProvider := FOrderProvider.getOrder(portalId);
      except
         on E: EOrderProviderAuthenticationException do
            finalizeAttempt(siAuthenticationFailed, E.Message);

         on E: EOrderProviderNotFoundException do
            finalizeAttempt(siOrderNotFound, E.Message);

         on E: EOrderProviderException do
            finalizeAttempt(siApiFailure, E.Message);

         on E: EOrderIntegrationDatabaseWriteException do
            finalizeAttempt(siDatabaseWriteFailed, E.Message);

         on E: EOrderIntegrationAlreadyImportedException do
            finalizeAttempt(siAlreadyImported, E.Message);

         on E: EOrderIntegrationMissingMasterDataException do
            finalizeAttempt(siRejectedMissingMasterData, E.Message);

         on E: EOrderIntegrationInsufficientStockException do
            finalizeAttempt(siInsufficientStock, E.Message);

         on E: Exception do
            raise;
      end;
   finally
      if Assigned(Integration) then
         FreeAndNil(Integration);

      if Assigned(OrderProvider) then
         FreeAndNil(OrderProvider);

   end;
end;

procedure TOrderIntegrationService.update(const Integration: TOrderIntegration);
begin
   FRepository.update(Integration);
end;

end.
