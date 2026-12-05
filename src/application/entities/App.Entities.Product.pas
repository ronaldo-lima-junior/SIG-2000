unit App.Entities.Product;

interface

type
   TProduct = class
   private
      FId: Integer;
      FPortalId: Integer;
      FDescription: String;
      Fquantity: Integer;
      FReservedQuantity: Integer;
      FAvailableQuantity: Integer;
   public
      property Id: Integer read FId write FId;
      property PortalId: Integer read FPortalId write FPortalId;
      property Description: String read FDescription write FDescription;
      property Quantity: Integer read Fquantity write Fquantity;
      property ReservedQuantity: Integer read FReservedQuantity write FReservedQuantity;
      property AvailableQuantity: Integer read FAvailableQuantity write FAvailableQuantity;
   end;

implementation

end.
