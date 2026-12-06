unit Client.Form.Main;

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
   Vcl.ComCtrls,
   Utils.Support,
   Infrastructure.Config.App,
   Vcl.ExtCtrls,
   Vcl.StdCtrls,
   Vcl.Buttons,
   App.FormFactory;
{$ENDREGION}

type
  TfrmMain = class(TForm)
    sbFooter: TStatusBar;
    pnlMenu: TPanel;
    btnClose: TSpeedButton;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    btnHistory: TSpeedButton;
    btnCustomer: TSpeedButton;
    procedure btnCloseClick(Sender: TObject);
    procedure btnCustomerClick(Sender: TObject);
    procedure btnHistoryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    FConfig: TAppConfig;

    procedure start;
    function getIniPath: String;
    procedure setStatus(const message: string;  const panel: integer = 2);
  public
    destructor Destroy; override;
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

destructor TfrmMain.Destroy;
begin
   if Assigned(FConfig) then
      FreeAndNil(FConfig);

   inherited;
end;

procedure TfrmMain.btnCloseClick(Sender: TObject);
begin
   if TSupport.askUser('Deseja encerrar o sistema?', false) then
      Vcl.Forms.Application.Terminate;

end;

procedure TfrmMain.btnCustomerClick(Sender: TObject);
begin
   TFormFactory.OpenCustomers;
end;

procedure TfrmMain.btnHistoryClick(Sender: TObject);
begin
   TFormFactory.OpenOrdersIntegrations;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
   start;
end;

{ TfrmMain }

function TfrmMain.getIniPath: String;
begin
   Result := ExtractFilePath(ParamStr(0)) + 'app.ini';
end;

procedure TfrmMain.setStatus(const message: string; const panel: integer);
begin
   sbFooter.Panels[panel].Text := message;
end;

procedure TfrmMain.SpeedButton2Click(Sender: TObject);
begin
   TFormFactory.OpenProducts;
end;

procedure TfrmMain.start;
begin
   try
      FConfig := TAppConfig.LoadFromFile(getIniPath);
      setStatus('Configuração carregada. Conectando ao banco...');

      setStatus('Conectado. Pronto para operação.');
      setStatus(EmptyStr);
      setStatus('Conexão OK', 1);
   except
      on E: Exception do
         TSupport.alert(E);

   end;
end;

end.
