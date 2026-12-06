unit App.Entities.Order.Provider;

interface

{$REGION 'Uses'}
uses
   Generics.Collections, 
   System.SysUtils;
{$ENDREGION}

type
   TProductProvider = class
   private
      FId: Integer;
      FQuantity: Integer;
      FPrice: Double;
      FTotal: Double;
   public
      property Id: Integer read FId write FId;
      property Quantity: Integer read FQuantity write FQuantity;
      property Price: Double read FPrice write FPrice;
      property Total: Double read FTotal write FTotal;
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

end.
