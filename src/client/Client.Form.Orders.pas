unit Client.Form.Orders;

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
   Datasnap.DBClient,
   System.Actions,
   Vcl.ActnList,
   Vcl.Grids,
   Vcl.DBGrids,
   Vcl.StdCtrls,
   Vcl.ComCtrls,
   Vcl.Buttons,
   Vcl.ExtCtrls,
   App.Interfaces.OrderService,
   Generics.Collections,
   Utils.Support,
   App.Entities.Order;
{$ENDREGION}

type
  TfrmOrders = class(TfrmDefault)
    lblPCod: TLabel;
    Label1: TLabel;
    lblPPortal: TLabel;
    edtPId: TEdit;
    edtPName: TEdit;
    edtPPortal: TEdit;
    Label2: TLabel;
    edtPCustomerId: TEdit;
    cdsMainID: TIntegerField;
    cdsMainDATETIME: TDateTimeField;
    cdsMainCUSTOMER_ID: TIntegerField;
    cdsMainCUSTOMER_NAME: TStringField;
    cdsMainTOTAL: TFloatField;
    lblId: TLabel;
    lblName: TLabel;
    lblPortalCode: TLabel;
    edtId: TEdit;
    edtName: TEdit;
    edtPortalCode: TEdit;
    DBGrid1: TDBGrid;
    dsItems: TDataSource;
    cdsItems: TClientDataSet;
    cdsItemsSEQUENCE: TIntegerField;
    cdsItemsPRODUCT_ID: TIntegerField;
    cdsItemsQUANTITY: TIntegerField;
    cdsItemsPRICE: TFloatField;
    cdsItemsTOTAL: TFloatField;
    cdsItemsPRODUCT_DESCRIPTION: TStringField;
  private
    FService: IOrderService;
  protected
    procedure fillRecord; override;
    procedure search; override;
    procedure clearFields; override;
  public
    constructor Create(const service: IOrderService); reintroduce;
  end;

var
  frmOrders: TfrmOrders;

implementation

{$R *.dfm}

{ TfrmOrders }

procedure TfrmOrders.clearFields;
begin
   inherited;
   edtId.Clear;
   edtPortalCode.Clear;
   edtName.Clear;

   if cdsItems.Active then
      cdsItems.Close;

end;

constructor TfrmOrders.Create(const service: IOrderService);
begin
   inherited Create(Application);

   FService := service;
end;

procedure TfrmOrders.fillRecord;
var
   Order: TOrder;
   Item: TOrderItem;
begin
   Order := nil;
   try
      try
         CurrentRecord := cdsMainID.AsInteger;
         edtId.Text := CurrentRecord.ToString;
         edtName.Text := cdsMainCUSTOMER_NAME.AsString;
         Order := FService.getById(CurrentRecord);
         if not Assigned(Order) then
            exit;

         edtPortalCode.Text := Order.Portalid.ToString;
         TSupport.prepareClientDataSet(cdsItems);
         for Item in Order.Items do
         begin
            cdsItems.Append;
            cdsItemsSEQUENCE.AsInteger := Item.Sequence;
            cdsItemsPRODUCT_ID.AsInteger := Item.ProductId;
            cdsItemsQUANTITY.AsInteger := Item.Quantity;
            cdsItemsPRICE.AsFloat := Item.Price;
            cdsItemsTOTAL.AsFloat := Item.Total;
            cdsItemsPRODUCT_DESCRIPTION.AsString := Item.ProductDescription;
            cdsItems.Post;
         end;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsItems.First;
      cdsItems.EnableControls;
      if Assigned(Order) then
         FreeAndNil(Order);

   end;
end;

procedure TfrmOrders.search;
var
   Orders: TObjectList<TOrder>;
   Order: TOrder;
begin
   Orders := nil;
   try
      try
         Orders := FService.search(StrToIntDef(edtPId.Text, 0),
            StrToIntDef(edtPPortal.Text, 0),
            StrToIntDef(edtPCustomerId.Text, 0),
            Trim(edtPName.Text));

         if not Assigned(Orders) then
            Exit;

         TSupport.prepareClientDataSet(cdsMain);
         for Order in Orders do
         begin
            cdsMain.Append;
            cdsMainID.AsInteger := Order.Id;
            cdsMainDATETIME.AsDateTime := Order.Date;
            cdsMainCUSTOMER_ID.AsInteger := Order.CustomerId;
            cdsMainCUSTOMER_NAME.AsString := Order.CustomerName;
            cdsMainTOTAL.AsFloat := Order.Total;
            cdsMain.Post;
         end;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsMain.EnableControls;
      cdsMain.First;

      if Assigned(Orders) then
         FreeAndNil(Orders);

   end;
end;

end.
