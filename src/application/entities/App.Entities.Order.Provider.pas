unit App.Entities.Order.Provider;

interface

{$REGION 'Uses'}
uses
   Generics.Collections, 
   System.SysUtils,
   App.Entities.Order;
{$ENDREGION}

type
   TProductProvider = class
   private
      FId: Integer;
      FQuantity: Integer;
      FPrice: Double;
      FTotal: Double;
      FProductId: Integer;
   public
      property Id: Integer read FId write FId;
      property Quantity: Integer read FQuantity write FQuantity;
      property Price: Double read FPrice write FPrice;
      property Total: Double read FTotal write FTotal;
      property ProductId: Integer read FProductId write FProductId;
   end;

   TOrderProvider = class
   private
      FId: Integer;
      FUserId: Integer;
      FTotal: Double;
      FProducts: TObjectList<TProductProvider>;
   public
      property Id: Integer read FId write FId;
      property UserId: Integer read FUserId write FUserId;
      property Total: Double read FTotal write FTotal;
      property Products: TObjectList<TProductProvider> read FProducts write FProducts;

      constructor Create;
      destructor Destroy; override;
      function ToEntity(const customerId: Integer): TOrder;
   end;
implementation

{ TOrderProvider }

constructor TOrderProvider.Create;
begin
   FProducts := TObjectList<TProductProvider>.Create;
end;

destructor TOrderProvider.Destroy;
begin
   FreeAndNil(FProducts);
   
   inherited;
end;

function TOrderProvider.ToEntity(const customerId: Integer): TOrder;
var
   Item: TOrderItem;
   i: integer;
begin
   Result := nil;
   try
      try
         Result := TOrder.Create;
         Result.Portalid := FId;
         Result.CustomerId := customerId;
         Result.Date := now;
         Result.Total := FTotal;
         for i := 0 to FProducts.Count - 1 do
         begin
            Item := TOrderItem.Create;
            Item.Sequence := i + 1;
            Item.OrderId := 0;
            Item.ProductId := FProducts.Items[i].ProductId;
            Item.PortalId := FProducts.Items[i].FId;
            Item.Quantity := FProducts.Items[i].Quantity;
            Item.Price := FProducts.Items[i].Price;
            Item.Total := FProducts.Items[i].Total;
            Result.Items.Add(Item);
         end;
      except
         if Assigned(Result) then
            FreeAndNil(Result);

         raise;
      end;
   finally

   end;
end;

end.
