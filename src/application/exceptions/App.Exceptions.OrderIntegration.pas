unit App.Exceptions.OrderIntegration;

interface

{$REGION 'Uses'}
uses
   System.SysUtils;
{$ENDREGION}

type
   EOrderIntegrationException = class(Exception);

   EOrderIntegrationAlreadyImportedException = class(EOrderIntegrationException);

   EOrderIntegrationMissingMasterDataException = class(EOrderIntegrationException);

   EOrderIntegrationInsufficientStockException = class(EOrderIntegrationException);

   EOrderIntegrationDatabaseWriteException = class(EOrderIntegrationException);

implementation

end.
