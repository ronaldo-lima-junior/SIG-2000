unit Client.Form.Default;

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
   Vcl.ExtCtrls,
   Vcl.Buttons,
   System.Actions,
   Vcl.ActnList,
   Utils.Support,
   Vcl.ComCtrls,
   Vcl.StdCtrls,
   Data.DB,
   Vcl.Grids,
   Vcl.DBGrids,
   Datasnap.DBClient,
   Utils.Cons;
{$ENDREGION}

type
  TfrmDefault = class(TForm)
    pnlControls: TPanel;
    btnNew: TSpeedButton;
    btnPersist: TSpeedButton;
    btnCancel: TSpeedButton;
    btnDelete: TSpeedButton;
    btnClose: TSpeedButton;
    aclList: TActionList;
    actNew: TAction;
    actPersist: TAction;
    actCancel: TAction;
    actDelete: TAction;
    pcMain: TPageControl;
    tsMain: TTabSheet;
    tsDetails: TTabSheet;
    GroupBox1: TGroupBox;
    grdMain: TDBGrid;
    btnSearch: TSpeedButton;
    dsMain: TDataSource;
    cdsMain: TClientDataSet;
    gbData: TGroupBox;
    procedure FormCreate(Sender: TObject);
    procedure actCancelExecute(Sender: TObject);
    procedure actDeleteExecute(Sender: TObject);
    procedure actNewExecute(Sender: TObject);
    procedure actPersistExecute(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdMainDblClick(Sender: TObject);
  private
    FUpdatedRecord: Boolean;
    FCurrentRecord: Integer;
    FInserting: Boolean;
    procedure SetUpdatedRecord(const Value: Boolean);
    procedure SetCurrentRecord(const Value: Integer);
  protected
    procedure freeControls; virtual;
    procedure cancelRecord; virtual;
    procedure deleteRecord; virtual;
    procedure newRecord; virtual;
    procedure persistRecord; virtual;
    procedure start(); virtual;
    procedure clearMemory; virtual;
    procedure search; virtual;
    procedure fillRecord; virtual;
    procedure clearFields; virtual;

    property UpdatedRecord: Boolean read FUpdatedRecord write SetUpdatedRecord;
    property CurrentRecord: Integer read FCurrentRecord write SetCurrentRecord;
    property Inserting: Boolean read FInserting write FInserting;
  public
  end;

var
  frmDefault: TfrmDefault;

implementation

{$R *.dfm}

procedure TfrmDefault.FormCreate(Sender: TObject);
begin
   start;
end;

procedure TfrmDefault.actCancelExecute(Sender: TObject);
begin
   cancelRecord;
end;

procedure TfrmDefault.actDeleteExecute(Sender: TObject);
begin
   deleteRecord;
end;

procedure TfrmDefault.actNewExecute(Sender: TObject);
begin
   newRecord;
end;

procedure TfrmDefault.actPersistExecute(Sender: TObject);
begin
   persistRecord;
end;

procedure TfrmDefault.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TfrmDefault.btnSearchClick(Sender: TObject);
begin
   search;
end;

procedure TfrmDefault.cancelRecord;
begin
   try
      if Inserting then
      begin
         clearFields;
         UpdatedRecord := false;
      end
      else
         fillRecord;


   finally
      freeControls;
      Inserting := false;
   end;
end;

procedure TfrmDefault.clearFields;
begin
   CurrentRecord := 0;
end;

procedure TfrmDefault.clearMemory;
begin

end;

procedure TfrmDefault.deleteRecord;
begin
   if CurrentRecord = 0 then
         Exit;

   if not TSupport.askUser(QST_DEL, false) then
      Exit;
end;

procedure TfrmDefault.fillRecord;
begin

end;

procedure TfrmDefault.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if UpdatedRecord then
      CanClose := TSupport.askUser('Há alterações ainda não gravadas. Deseja continuar?', true);

   if CanClose then
      inherited;

end;

procedure TfrmDefault.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #27) and (UpdatedRecord) then
   begin
      Key := #0;
      cancelRecord;
      Exit;
   end;

   inherited;
end;

procedure TfrmDefault.freeControls;
begin
   actPersist.Enabled := FUpdatedRecord;
   actCancel.Enabled := FUpdatedRecord;
   actDelete.Enabled := false;

   if CurrentRecord = 0 then
      Exit;

   actDelete.Enabled := true;
end;

procedure TfrmDefault.grdMainDblClick(Sender: TObject);
begin
   if cdsMain.IsEmpty then
      Exit;

   fillRecord;
   pcMain.ActivePageIndex := 1;
end;

procedure TfrmDefault.newRecord;
begin
   clearFields;
   Inserting := true;
   pcMain.ActivePageIndex := 1;
end;

procedure TfrmDefault.persistRecord;
begin

end;

procedure TfrmDefault.search;
begin

end;

procedure TfrmDefault.SetCurrentRecord(const Value: Integer);
begin
   FCurrentRecord := Value;
end;

procedure TfrmDefault.SetUpdatedRecord(const Value: Boolean);
var
   current: boolean;
begin
   current := UpdatedRecord;
   FUpdatedRecord := Value;

   if current <> FUpdatedRecord then
      freeControls;

end;

procedure TfrmDefault.start;
begin
   pcMain.ActivePageIndex := 0;
end;

end.
