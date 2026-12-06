unit App.Exceptions.OrderProvider;

interface

{$REGION 'Uses'}
uses
   System.SysUtils;
{$ENDREGION}

type
   EOrderProviderException = class(Exception);
   EOrderProviderAuthenticationException = class(EOrderProviderException);
   EOrderProviderNotFoundException = class(EOrderProviderException);
   EOrderProviderApiException = class(EOrderProviderException);

implementation

end.
