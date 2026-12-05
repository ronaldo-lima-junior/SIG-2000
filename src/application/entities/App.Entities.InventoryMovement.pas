unit App.Entities.InventoryMovement;

interface

type
   TMovementType = (mtInbound, mtOutbound);

   TInventoryMovement = class
   private
      FId: Integer;
      FProductId: Integer;
      FDateTime: TDateTime;
      FType: TMovementType;
      FQuantity: Integer;
      FReason: String;
      FBeforeQuantity: Integer;
      FAfterQuantity: Integer;
   public
      property Id: Integer read FId write FId;
      property ProductId: Integer read FProductId write FProductId;
      property DateTime: TDateTime read FDateTime write FDateTime;
      property &Type: TMovementType read FType write FType;
      property Quantity: Integer read FQuantity write FQuantity;
      property Reason: String read FReason write FReason;
      property BeforeQuantity: Integer read FBeforeQuantity write FBeforeQuantity;
      property AfterQuantity: Integer read FAfterQuantity write FAfterQuantity;
   end;

implementation

end.
