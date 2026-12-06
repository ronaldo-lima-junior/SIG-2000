unit Infrastructure.Config.App;

interface

{$REGION 'Uses'}
uses
   System.SysUtils,
   System.IniFiles,
   Utils.Support;
{$ENDREGION}

type
   TAppConfig = class
   private
      FDatabaseServer: String;
      FApiUsername: string;
      FDatabasePort: Integer;
      FHttpResponseTimeout: Integer;
      FDatabasePassword: string;
      FDatabaseUser: string;
      FHttpConnectionTimeout: Integer;
      FFirebirdClientLibrary: string;
      FApiBaseUrl: string;
      FDatabaseCharacterSet: string;
      FDatabasePath: string;
      FApiPassword: string;

      procedure validate;
   public
      property DatabaseServer: String read FDatabaseServer write FDatabaseServer;
      property DatabasePort: Integer read FDatabasePort write FDatabasePort;
      property DatabasePath: string read FDatabasePath write FDatabasePath;
      property DatabaseUser: string read FDatabaseUser write FDatabaseUser;
      property DatabasePassword: string read FDatabasePassword write FDatabasePassword;
      property DatabaseCharacterSet: string read FDatabaseCharacterSet write FDatabaseCharacterSet;
      property FirebirdClientLibrary: string read FFirebirdClientLibrary write FFirebirdClientLibrary;
      property ApiBaseUrl: string read FApiBaseUrl write FApiBaseUrl;
      property ApiUsername: string read FApiUsername write FApiUsername;
      property ApiPassword: string read FApiPassword write FApiPassword;
      property HttpConnectionTimeout: Integer read FHttpConnectionTimeout write FHttpConnectionTimeout;
      property HttpResponseTimeout: Integer read FHttpResponseTimeout write FHttpResponseTimeout;


      class function LoadFromFile(const fileName: string): TAppConfig;
   end;

implementation

{ TAppConfig }

class function TAppConfig.LoadFromFile(const fileName: string): TAppConfig;
var
   IniFile: TIniFile;
begin
   IniFile := nil;
   Result := nil;
   try
      try
         if not FileExists(fileName) then
            raise Exception.Create(Format('Arquivo de configuração não encontrado: %s. ' +
            'Copie config/app.ini.example para app.ini e ajuste os dados.', [fileName]));

         Result := TAppConfig.Create;
         IniFile := TIniFile.Create(fileName);
         Result.DatabaseServer := IniFile.ReadString('Database', 'Server', '127.0.0.1');
         Result.DatabasePort := IniFile.ReadInteger('Database', 'Port', 3050);
         Result.DatabasePath := IniFile.ReadString('Database', 'Path', '');
         Result.DatabaseUser := IniFile.ReadString('Database', 'User', 'SYSDBA');
         Result.DatabasePassword := IniFile.ReadString('Database', 'Password', '');
         Result.DatabaseCharacterSet := IniFile.ReadString('Database', 'CharacterSet', 'UTF8');
         Result.FirebirdClientLibrary := IniFile.ReadString('Database', 'ClientLibrary', 'fbclient.dll');
         Result.ApiBaseUrl := IniFile.ReadString('Api', 'BaseUrl', 'https://dummyjson.com');
         Result.ApiUsername := IniFile.ReadString('Api', 'Username', '');
         Result.ApiPassword := IniFile.ReadString('Api', 'Password', '');
         Result.HttpConnectionTimeout := IniFile.ReadInteger('Http', 'ConnectionTimeout', 10000);
         Result.HttpResponseTimeout := IniFile.ReadInteger('Http', 'ResponseTimeout', 20000);
         Result.validate;
      except
         if Assigned(Result) then
            FreeAndNil(Result);

         raise;
      end;
   finally
      if Assigned(IniFile) then
         FreeAndNil(IniFile);

   end;
end;

procedure TAppConfig.validate;
begin
   if Trim(FDatabasePath).IsEmpty then
    raise Exception.Create('Database.Path não foi configurado em app.ini.');

  if Trim(FDatabaseUser).IsEmpty then
    raise Exception.Create('Database.User não foi configurado em app.ini.');

  if Trim(FApiBaseUrl).IsEmpty then
    raise Exception.Create('Api.BaseUrl não foi configurado em app.ini.');

  if (Trim(FApiUsername).IsEmpty) or (Trim(FApiPassword).IsEmpty) then
    raise Exception.Create('Configure Api.Username e Api.Password em app.ini.');

  if (FDatabasePort <= 0) or (FHttpConnectionTimeout <= 0) or
     (FHttpResponseTimeout <= 0) then
    raise Exception.Create('Porta e timeouts devem ser valores positivos.');

end;

end.
