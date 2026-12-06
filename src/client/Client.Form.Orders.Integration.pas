unit Client.Form.Orders.Integration;

interface

{$REGION 'Uses'}
uses
   Winapi.Windows,
   Winapi.Messages,
   System.SysUtils,
   System.Variants,
   System.Classes,
   Vcl.Graphics,
   Vcl.Controls,
   Vcl.Forms,
   Vcl.Dialogs,
   Data.DB,
   Vcl.Grids,
   Vcl.DBGrids,
   Vcl.ExtCtrls,
   Vcl.StdCtrls,
   Vcl.Buttons,
   Datasnap.DBClient,
   App.Interfaces.OrderIntegrationService,
   Utils.Support,
   System.Generics.Collections,
   App.Entities.Order.Integration;
{$ENDREGION}

type
  TfrmOrdersIntegration = class(TForm)
    pnlIntegration: TPanel;
    Panel2: TPanel;
    pnlRetry: TPanel;
    DBGrid1: TDBGrid;
    pnlReload: TPanel;
    gbIntegration: TGroupBox;
    lblOrderIntegration: TLabel;
    edtOrderIntegration: TEdit;
    btnIntegration: TSpeedButton;
    btnRetry: TSpeedButton;
    dsIntegrations: TDataSource;
    cdsIntegrations: TClientDataSet;
    btnReload: TSpeedButton;
    cdsIntegrationsID: TIntegerField;
    cdsIntegrationsPORTAL_ID: TIntegerField;
    cdsIntegrationsSTART: TDateTimeField;
    cdsIntegrationsEND: TStringField;
    cdsIntegrationsSTATUS: TStringField;
    cdsIntegrationsMESSAGE: TStringField;
    cdsIntegrationsORIGIN_ID: TIntegerField;
    cdsIntegrationsERROR: TBooleanField;
    procedure btnIntegrationClick(Sender: TObject);
    procedure btnReloadClick(Sender: TObject);
    procedure btnRetryClick(Sender: TObject);
    procedure cdsIntegrationsAfterScroll(DataSet: TDataSet);
    procedure dsIntegrationsDataChange(Sender: TObject; Field: TField);
  private
    FService: IOrderIntegrationService;

    procedure search;
    procedure retry;
  public
    constructor Create(const service: IOrderIntegrationService); reintroduce;
  end;

var
  frmOrdersIntegration: TfrmOrdersIntegration;

implementation

{$R *.dfm}

procedure TfrmOrdersIntegration.btnIntegrationClick(Sender: TObject);
begin
   if Trim(edtOrderIntegration.Text).IsEmpty then
      Exit;

   if StrToIntDef(edtOrderIntegration.Text, 0) = 0 then
      Exit;

   FService.importOrder(StrToIntDef(edtOrderIntegration.Text, 0));
   TSupport.alert('Processo de importação concluído, consulte o resultado abaixo.');
   search;
end;

constructor TfrmOrdersIntegration.Create(const service: IOrderIntegrationService);
begin
   inherited Create(Application);

   FService := service;
end;

procedure TfrmOrdersIntegration.btnReloadClick(Sender: TObject);
begin
   search;
end;

procedure TfrmOrdersIntegration.btnRetryClick(Sender: TObject);
begin
   if cdsIntegrationsERROR.Value then
      retry;
end;

procedure TfrmOrdersIntegration.cdsIntegrationsAfterScroll(DataSet: TDataSet);
begin
   btnRetry.Enabled := cdsIntegrationsERROR.Value;
end;

procedure TfrmOrdersIntegration.dsIntegrationsDataChange(Sender: TObject;
    Field: TField);
begin
   btnRetry.Enabled := not cdsIntegrations.IsEmpty;
end;

procedure TfrmOrdersIntegration.retry;
var
   registerCustomer: Boolean;
begin
   registerCustomer := false;
   if ((cdsIntegrationsSTATUS.AsString = 'REJEITADO CADASTRO') and
      (cdsIntegrationsMESSAGE.AsString.Contains('Cliente')))  then
       registerCustomer := TSupport.askUser('Deseja cadastrar o cliente desse pedido?', false);

   FService.importOrder(cdsIntegrationsPORTAL_ID.AsInteger, cdsIntegrationsID.AsInteger, registerCustomer);
   TSupport.alert('Processo de importação concluído, consulte o resultado.');
   search;
end;

procedure TfrmOrdersIntegration.search;
var
   Integrations: TObjectList<TOrderIntegration>;
   Integration: TOrderIntegration;
begin
   Integrations := nil;
   try
      try
         TSupport.prepareClientDataSet(cdsIntegrations);
         Integrations := FService.getAll;
         for Integration in Integrations do
         begin
            cdsIntegrations.Append;
            cdsIntegrationsID.AsInteger := Integration.Id;
            cdsIntegrationsPORTAL_ID.AsInteger := Integration.PortalId;
            cdsIntegrationsSTART.AsDateTime := Integration.Start;
            if Integration.&End > 0 then
               cdsIntegrationsEND.AsString := FormatDateTime('dd/mm/yyyy hh:nn', Integration.&End);

            cdsIntegrationsERROR.Value := true;
            if (Integration.Status in [siInProgress, siImported, siAlreadyImported]) then
               cdsIntegrationsERROR.Value := false;

            case Integration.Status of
               siInProgress: cdsIntegrationsSTATUS.AsString := 'EM ANDAMENTO';
               siImported: cdsIntegrationsSTATUS.AsString := 'IMPORTADO';
               siAlreadyImported: cdsIntegrationsSTATUS.AsString := 'JÁ IMPORTADO';
               siOrderNotFound: cdsIntegrationsSTATUS.AsString := 'PEDIDO NÃO ENCONTRADO';
               siAuthenticationFailed: cdsIntegrationsSTATUS.AsString := 'FALHA AUTENTICAÇÃO';
               siApiFailure: cdsIntegrationsSTATUS.AsString := 'FALHA API';
               siRejectedMissingMasterData: cdsIntegrationsSTATUS.AsString := 'REJEITADO CADASTRO';
               siInsufficientStock: cdsIntegrationsSTATUS.AsString := 'ESTOQUE INSUFICIENTE';
               siDatabaseWriteFailed: cdsIntegrationsSTATUS.AsString := 'FALHA GRAVAÇÃO';
            end;

            cdsIntegrationsMESSAGE.AsString := Integration.Message;
            cdsIntegrationsORIGIN_ID.AsInteger := Integration.OriginId;
            cdsIntegrations.Post;
         end;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsIntegrations.First;
      cdsIntegrations.EnableControls;

      if Assigned(Integrations) then
         FreeAndNil(Integrations);

   end;
end;

end.
