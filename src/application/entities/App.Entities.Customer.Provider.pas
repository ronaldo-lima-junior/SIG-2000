unit App.Entities.Customer.Provider;

interface

type
   TCustomerProvider = class
   private
      FId: Integer;
      FLastName: String;
      FFirstName: String;
   public
      property Id: Integer read FId write FId;
      property LastName: String read FLastName write FLastName;
      property FirstName: String read FFirstName write FFirstName;
   end;
implementation

end.
