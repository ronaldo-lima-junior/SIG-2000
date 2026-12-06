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
   App.Interfaces.CustomerRepository,
   App.Entities.Customer,
   App.Entities.Order,
   App.Interfaces.OrderRepository,
   App.Entities.Product, App.Entities.Customer.Provider;
{$ENDREGION}

type
   TOrderIntegrationService = class(TInterfacedObject, IOrderIntegrationService)
   private
      FRepository: IOrderIntegrationRepository;
      FProductRepository: IProductRepository;
      FCustomerRepository: ICustomerRepository;
      FOrderRepository: IOrderRepository;
      FOrderProvider: IOrderProvider;
   public
      constructor Create(const repository: IOrderIntegrationRepository;
         const orderProvider: IOrderProvider;
         const productRepository: IProductRepository;
         const customerRepository: ICustomerRepository;
         const orderRepository: IOrderRepository);

      function getAll: TObjectList<TOrderIntegration>;
      function getById(const id: Integer): TOrderIntegration;
      procedure add(Integration: TOrderIntegration);
      procedure update(const Integration: TOrderIntegration);
      procedure importOrder(const portalId: Integer; const originId: integer = 0;
         const registerCustomer: boolean = false);
   end;

implementation

{ TOrderIntegrationService }

procedure TOrderIntegrationService.add(Integration: TOrderIntegration);
begin
   FRepository.add(Integration);
end;

constructor TOrderIntegrationService.Create(const repository: IOrderIntegrationRepository;
   const orderProvider: IOrderProvider; const productRepository: IProductRepository;
      const customerRepository: ICustomerRepository;
         const orderRepository: IOrderRepository);
begin
   inherited Create;

   FRepository := repository;
   FProductRepository := productRepository;
   FCustomerRepository := customerRepository;
   FOrderRepository := orderRepository;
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

procedure TOrderIntegrationService.importOrder(const portalId: Integer; const originId: integer;
   const registerCustomer: boolean);
var
   OrderProvider: TOrderProvider;
   Integration: TOrderIntegration;
   customerId: Integer;
   Order: TOrder;

   procedure finalizeAttempt(const Status: TIntegrationStatus; const message: string);
   begin
      Integration.&End := now;
      Integration.Message := message;
      Integration.Status := status;
      update(Integration);
   end;

   function checkCustomer(const userId: Integer): integer;
   var
      Customer: TCustomer;
   begin
      Customer := nil;
      try
         try
            Customer := FCustomerRepository.getByPortalId(nil, userId);
            if not Assigned(Customer) then
               raise EOrderIntegrationMissingMasterDataException.CreateFmt('Cliente [%d] não encontrado', [userId]);

            Result := Customer.Id;
         except
            raise;
         end;
      finally
         if Assigned(Customer) then
            FreeAndNil(Customer);

      end;
   end;

   procedure checkOrder(const portalId: Integer);
   var
      Order: TOrder;
   begin
      Order := nil;
      try
         try
            Order := FOrderRepository.getByPortalId(portalId);
            if Assigned(Order) then
               raise EOrderIntegrationAlreadyImportedException.CreateFmt('Pedido já importado como ID %d', [Order.Id]);

         except
            raise;
         end;
      finally
         if Assigned(Order) then
            FreeAndNil(Order);

      end;
   end;

   procedure checkProducts(const Items: TObjectList<TOrderItem>);
   var
      Product: TProduct;
      Item: TOrderItem;
   begin
      Product := nil;
      try
         try
            for Item in Items do
            begin
               try
                  Product := FProductRepository.getByPortalId(nil, Item.PortalId);
                  if not Assigned(Product) then
                     raise EOrderIntegrationMissingMasterDataException.CreateFmt('Produto ID %d não cadastrado', [Item.PortalId]);

                  Item.ProductId := Product.Id;
                  if Product.AvailableQuantity < Item.Quantity then
                     raise EOrderIntegrationInsufficientStockException.CreateFmt('Produdo %d com saldo indisponível ' + sLineBreak +
                        'Qtde. solicitada: %d ' + sLineBreak + 'Qtde. disponível: %d ',
                           [Item.ProductId, Item.Quantity, Product.AvailableQuantity]);
               finally
                  if Assigned(Product) then
                     FreeAndNil(Product);

               end;

            end;
         except
            raise;
         end;
      finally
         if Assigned(Product) then
            FreeAndNil(Product);

      end;
   end;

   procedure regCustomer;
   var
      Customer: TCustomer;
      CustomerProvider: TCustomerProvider;
   begin
      Customer := nil;
      CustomerProvider := nil;
      try
         try
            CustomerProvider := FOrderProvider.getCustomer(OrderProvider.UserId);
            if not Assigned(CustomerProvider) then
               Exit;

            Customer := TCustomer.Create;
            Customer.PortalId := OrderProvider.UserId;
            Customer.Name := Format('%s %s', [CustomerProvider.FirstName, CustomerProvider.LastName]);
            FCustomerRepository.add(Customer);
         except
            raise;
         end;
      finally
         if Assigned(Customer) then
            FreeAndNil(Customer);

         if Assigned(CustomerProvider) then
            FreeAndNil(CustomerProvider);

      end;
   end;

begin
   OrderProvider := nil;
   Integration := nil;
   Order := nil;
   try
      try
         Integration := TOrderIntegration.Create;
         Integration.PortalId := portalId;
         Integration.Start := now;
         Integration.Status := siInProgress;
         Integration.Message := 'Importação do pedido em andamento';
         Integration.OriginId := originId;
         add(Integration);
         checkOrder(portalId);
         OrderProvider := FOrderProvider.getOrder(portalId);
         if registerCustomer then
            regCustomer;

         customerId := checkCustomer(OrderProvider.UserId);

         Order := OrderProvider.ToEntity(customerId);
         checkProducts(Order.Items);

         FOrderRepository.add(Order);

         finalizeAttempt(siImported, Format('Pedido importado como ID %d', [Order.Id]));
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
            finalizeAttempt(siDatabaseWriteFailed, E.Message);
      end;
   finally
      if Assigned(Integration) then
         FreeAndNil(Integration);

      if Assigned(OrderProvider) then
         FreeAndNil(OrderProvider);

      if Assigned(Order) then
         FreeAndNil(Order);

   end;
end;

procedure TOrderIntegrationService.update(const Integration: TOrderIntegration);
begin
   FRepository.update(Integration);
end;

end.
