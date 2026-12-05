unit App.Interfaces.DatabaseConnection;

interface

{$REGION 'Uses'}
uses
   Classes,
   FireDAC.Comp.Client,
   Infrastructure.Config.App;
{$ENDREGION}

type
   IDatabaseConnection = interface
   ['{576BDD53-1862-4362-94CE-076D9200CBB3}']

      function newConnection(const AOwner: TComponent): TFDConnection;
   end;
implementation

end.
