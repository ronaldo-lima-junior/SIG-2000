unit App.Entities.Customer;

interface

type
   TCustomer = class
   private
      FId: Integer;
      FPortalId: Integer;
      FName: String;
   public
      property Id: Integer read FId write FId;
      property PortalId: Integer read FPortalId write FPortalId;
      property Name: String read FName write FName;
   end;
implementation

end.
