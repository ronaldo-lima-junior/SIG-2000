unit Client.Form.Customers;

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
   Client.Form.Default,
   Data.DB,
   System.Actions,
   Vcl.ActnList,
   Vcl.Grids,
   Vcl.DBGrids,
   Vcl.StdCtrls,
   Vcl.ComCtrls,
   Vcl.Buttons,
   Vcl.ExtCtrls,
   Datasnap.DBClient,
   App.Interfaces.CustomerService,
   App.Entities.Customer,
   Generics.Collections,
   Utils.Support,
   Utils.Cons;
{$ENDREGION}

type
  TfrmCustomers = class(TfrmDefault)
    cdsMainID: TIntegerField;
    cdsMainNAME: TStringField;
    cdsMainPORTAL_CODE: TIntegerField;
    lblPCod: TLabel;
    edtPId: TEdit;
    Label1: TLabel;
    edtPName: TEdit;
    lblPPortal: TLabel;
    edtPPortal: TEdit;
    lblId: TLabel;
    edtId: TEdit;
    lblName: TLabel;
    edtName: TEdit;
    lblPortalCode: TLabel;
    edtPortalCode: TEdit;
    procedure edtPortalCodeChange(Sender: TObject);
  private
    FService: ICustomerService;
  protected
    procedure fillRecord; override;
    procedure search; override;
    procedure clearFields; override;
    procedure deleteRecord; override;
    procedure persistRecord; override;
  public

    constructor Create(const service: ICustomerService); reintroduce;
  end;

var
  frmCustomers: TfrmCustomers;

implementation

{$R *.dfm}

{ TfrmCustomers }

procedure TfrmCustomers.clearFields;
begin
   inherited;

   edtId.Clear;
   edtPortalCode.Clear;
   edtName.Clear;
end;

constructor TfrmCustomers.Create(const service: ICustomerService);
begin
   inherited Create(Application);

   FService := service;
end;

procedure TfrmCustomers.deleteRecord;
begin
   try
      inherited;
      FService.delete(CurrentRecord);
      pcMain.ActivePageIndex := 0;
      clearFields;
      search;
   except
      on E: Exception do
         TSupport.alert(E);

   end;
end;

procedure TfrmCustomers.edtPortalCodeChange(Sender: TObject);
begin
   UpdatedRecord := true;
end;

procedure TfrmCustomers.fillRecord;
begin
   CurrentRecord := cdsMainID.AsInteger;
   edtId.Text := CurrentRecord.ToString;
   edtPortalCode.Text := cdsMainPORTAL_CODE.AsString;
   edtName.Text := cdsMainNAME.AsString;

   UpdatedRecord := false;
   Inserting := false;
end;

procedure TfrmCustomers.persistRecord;
var
   Customer: TCustomer;
begin
   Customer := nil;
   inherited;
   try
      try
         Customer := TCustomer.Create;
         Customer.PortalId := StrToIntDef(edtPortalCode.Text, 0);
         Customer.Name := Trim(edtName.Text);
         if Inserting then
            FService.add(customer)
         else
         begin
            Customer.Id := CurrentRecord;
            FService.update(Customer);
         end;

         edtId.Text := Customer.Id.ToString;
         CurrentRecord := Customer.Id;
         UpdatedRecord := false;
         Inserting := false;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      if Assigned(Customer) then
         FreeAndNil(Customer);

   end;
end;

procedure TfrmCustomers.search;
var
   Customers: TObjectList<TCustomer>;
   Customer: TCustomer;
begin
   Customers := nil;
   try
      try
         Customers := FService.search(StrToIntDef(edtPId.Text, 0),
            StrToIntDef(edtPPortal.Text, 0),
            Trim(edtPName.Text));

         if not Assigned(Customers) then
            Exit;

         TSupport.prepareClientDataSet(cdsMain);
         for Customer in Customers do
         begin
            cdsMain.Append;
            cdsMainID.AsInteger := Customer.Id;
            cdsMainNAME.AsString := Customer.Name;
            cdsMainPORTAL_CODE.AsInteger := Customer.PortalId;
            cdsMain.Post;
         end;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsMain.EnableControls;
      cdsMain.First;

      if Assigned(Customers) then
         FreeAndNil(Customers);

   end;
end;

end.
