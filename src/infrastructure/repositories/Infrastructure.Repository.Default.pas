unit Infrastructure.Repository.Default;

interface

{$REGION 'Uses'}
uses
   App.Interfaces.DatabaseConnection,
   FireDAC.Comp.Client,
   System.SysUtils;
{$ENDREGION}

type
   TDefaultRepository = class(TInterfacedObject)
   private
      FConnection: IDatabaseConnection;
   protected
      function NewQuery: TFDQuery;
   public
      constructor Create(const connection: IDatabaseConnection);
   end;
implementation

{ TDefaultRepository }

constructor TDefaultRepository.Create(const connection: IDatabaseConnection);
begin
   inherited Create;

   FConnection := connection;
end;

function TDefaultRepository.NewQuery: TFDQuery;
begin
   Result := TFDQuery.Create(nil);

   try
      Result.Connection := FConnection.newConnection(Result);
   except
      FreeAndNil(Result);

      raise;
   end;
end;

end.
