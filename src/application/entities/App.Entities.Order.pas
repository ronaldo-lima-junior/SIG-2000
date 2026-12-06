unit App.Entities.Order;

interface

{$REGION 'Uses'}
uses
   Generics.Collections,
   System.SysUtils;
{$ENDREGION}

type
   TOrderItem = class
   private
      FOrderId: Integer;
      FSequence: Integer;
      FProductId: Integer;
      FQuantity: Integer;
      FPrice: Double;
      FTotal: Double;
      FPortalId: Integer;
      FProductDescription: String;
   public
      property OrderId: Integer read FOrderId write FOrderId;
      property Sequence: Integer read FSequence write FSequence;
      property ProductId: Integer read FProductId write FProductId;
      property Quantity: Integer read FQuantity write FQuantity;
      property Price: Double read FPrice write FPrice;
      property Total: Double read FTotal write FTotal;
      property PortalId: Integer read FPortalId write FPortalId;
      property ProductDescription: String read FProductDescription write FProductDescription;
   end;

   TOrder = class
   private
      FId: Integer;
      FPortalid: Integer;
      FCustomerId: Integer;
      FDate: TDateTime;
      FTotal: Double;
      FItems: TObjectList<TOrderItem>;
      FCustomerName: String;
   public
      property Id: Integer read FId write FId;
      property Portalid: Integer read FPortalid write FPortalid;
      property CustomerId: Integer read FCustomerId write FCustomerId;
      property Date: TDateTime read FDate write FDate;
      property Total: Double read FTotal write FTotal;
      property Items: TObjectList<TOrderItem> read FItems write FItems;
      property CustomerName: String read FCustomerName write FCustomerName;

      constructor Create;
      destructor Destroy; override;
   end;

implementation

{ TOrder }

constructor TOrder.Create;
begin
   FItems := TObjectList<TOrderItem>.Create;
end;

destructor TOrder.Destroy;
begin
   if Assigned(FItems) then
      FreeAndNil(FItems);

   inherited;
end;

end.
