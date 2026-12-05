unit Infrastructure.Database.Factory;

interface

{$REGION 'Uses}
uses
   System.SysUtils,
   FireDAC.Stan.Def,
   FireDAC.Stan.Option,
   FireDAC.Stan.Async,
   FireDAC.Phys,
   FireDAC.Phys.FB,
   FireDAC.DApt,
   FireDAC.Comp.Client,
   Infrastructure.Config.App;
{$ENDREGION}

type
   TDatabaseConnectionFactory = class
   public
      class function OpenConnection(const config: TAppConfig): TFDConnection;
   end;
implementation

{ TDatabaseConnectionFactory }

class function TDatabaseConnectionFactory.OpenConnection(const config: TAppConfig): TFDConnection;
begin
   Result := TFDConnection.Create(nil);
   try
      Result.LoginPrompt := False;
      Result.Params.Clear;
      Result.Params.Values['DriverID'] := 'FB';
      Result.Params.Values['Protocol'] := 'TCPIP';
      Result.Params.Values['Server'] := config.DatabaseServer;
      Result.Params.Values['Port'] := IntToStr(config.DatabasePort);
      Result.Params.Values['Database'] := config.DatabasePath;
      Result.Params.Values['User_Name'] := config.DatabaseUser;
      Result.Params.Values['Password'] := config.DatabasePassword;
      Result.Params.Values['CharacterSet'] := config.DatabaseCharacterSet;
      Result.Params.Values['SQLDialect'] := '3';
      if Trim(config.FirebirdClientLibrary) <> '' then
         Result.Params.Values['VendorLib'] := config.FirebirdClientLibrary;

      Result.ResourceOptions.CmdExecTimeout := 30000;
      Result.TxOptions.Isolation := xiReadCommitted;
      Result.Connected := True;
   except
      FreeAndNil(Result);
      raise;
   end;
end;

end.
