unit App.Entities.Order.Integration;

interface

{$REGION 'Uses'}
uses
  System.SysUtils;
{$ENDREGION}

type
   TIntegrationStatus = ( siInProgress, siImported, siAlreadyImported, siOrderNotFound, siAuthenticationFailed,
                           siApiFailure, siRejectedMissingMasterData, siInsufficientStock, siDatabaseWriteFailed);

   TOrderIntegration = class
   private
      FId: Integer;
      FPortalId: Integer;
      FStart: TDateTime;
      FEnd: TDateTime;
      FStatus: String;
      FMessage: String;
      FOriginId: Integer;
    function GetStatus: TIntegrationStatus;
    procedure SetStatus(const Value: TIntegrationStatus);
    procedure SetStatusValue(const Value: string);
   public
      property Id: Integer read FId write FId;
      property PortalId: Integer read FPortalId write FPortalId;
      property Start: TDateTime read FStart write FStart;
      property &End: TDateTime read FEnd write FEnd;
      property Status: TIntegrationStatus read GetStatus write SetStatus;
      property StatusValue: string read FStatus write SetStatusValue;
      property &Message: String read FMessage write FMessage;
      property OriginId: Integer read FOriginId write FOriginId;
   end;

implementation

{ TOrderIntegration }

function TOrderIntegration.GetStatus: TIntegrationStatus;
begin
   Result := siInProgress;

   if (FStatus = 'EM_ANDAMENTO') or (FStatus = 'EM ANDAMENTO') then
      Result := siInProgress
   else if FStatus = 'IMPORTADO' then
      Result := siImported
   else if (FStatus = 'JA_IMPORTADO') or (FStatus = 'JÁ IMPORTADO') then
      Result := siAlreadyImported
   else if (FStatus = 'NAO_ENCONTRADO') or (FStatus = 'PEDIDO NÃO ENCONTRADO') then
      Result := siOrderNotFound
   else if (FStatus = 'FALHA_AUTENTICACAO') or (FStatus = 'FALHA AUTENTICAÇÃO') then
      Result := siAuthenticationFailed
   else if (FStatus = 'FALHA_API') or (FStatus = 'FALHA API') then
      Result := siApiFailure
   else if (FStatus = 'REJEITADO_CADASTRO') or (FStatus = 'REJEITADO CADASTRO') then
      Result := siRejectedMissingMasterData
   else if (FStatus = 'ESTOQUE_INSUFICIENTE') or (FStatus = 'ESTOQUE INSUFICIENTE') then
      Result := siInsufficientStock
   else if (FStatus = 'FALHA_GRAVACAO') or (FStatus = 'FALHA GRAVAÇÃO') then
      Result := siDatabaseWriteFailed;

end;

procedure TOrderIntegration.SetStatus(const Value: TIntegrationStatus);
begin
   case Value of
      siInProgress: FStatus := 'EM_ANDAMENTO';
      siImported: FStatus := 'IMPORTADO';
      siAlreadyImported: FStatus := 'JA_IMPORTADO';
      siOrderNotFound: FStatus := 'NAO_ENCONTRADO';
      siAuthenticationFailed: FStatus := 'FALHA_AUTENTICACAO';
      siApiFailure: FStatus := 'FALHA_API';
      siRejectedMissingMasterData: FStatus := 'REJEITADO_CADASTRO';
      siInsufficientStock: FStatus := 'ESTOQUE_INSUFICIENTE';
      siDatabaseWriteFailed: FStatus := 'FALHA_GRAVACAO';
   end;
end;

procedure TOrderIntegration.SetStatusValue(const Value: string);
begin
   FStatus := UpperCase(Trim(Value));

   GetStatus;
end;

end.
