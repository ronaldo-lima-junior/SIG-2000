unit DatabaseConnection;

interface

{$REGION 'Uses'}
uses
   Classes,
   FireDAC.Comp.Client,
   App.Interfaces.DatabaseConnection,
   System.SysUtils,
   Infrastructure.Config.App, FireDAC.Stan.Option;
{$ENDREGION}

type
   TDatabaseConnection = class(TInterfacedObject, IDatabaseConnection)
   private
      FServer: string;
      FPort: Integer;
      FDatabase: string;
      FUser: string;
      FPassword: string;
      FCharset: string;
   public
      constructor Create(const config: TAppConfig);
      function newConnection(const AOwner: TComponent): TFDConnection;
   end;

implementation

{ TDatabaseConnection }

constructor TDatabaseConnection.Create(const config: TAppConfig);
begin
   inherited Create;

   FServer := config.DatabaseServer;
   FPort := config.DatabasePort;
   FDatabase := config.DatabasePath;
   FUser := config.DatabaseUser;
   FPassword := config.DatabasePassword;
   FCharset := config.DatabaseCharacterSet;
end;

function TDatabaseConnection.newConnection(const AOwner: TComponent): TFDConnection;
begin
   Result := TFDConnection.Create(AOwner);

   try
      Result.LoginPrompt := false;
      Result.Params.Values['DriverID'] := 'FB';
      Result.Params.Values['Server'] := FServer;
      Result.Params.Values['Port'] := IntToStr(FPort);
      Result.Params.Values['Database'] := FDatabase;
      Result.Params.Values['User_Name'] := FUser;
      Result.Params.Values['Password'] := FPassword;
      Result.Params.Values['CharacterSet'] := FCharset;

      Result.Connected := True;
      Result.TxOptions.Isolation := xiReadCommitted;
   except
      FreeAndNil(Result);
      raise;
   end;
end;

end.
