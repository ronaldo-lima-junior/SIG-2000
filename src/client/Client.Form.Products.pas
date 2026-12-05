unit Client.Form.Products;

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
   App.Interfaces.ProductService,
   System.Generics.Collections,
   App.Entities.Product,
   Utils.Support;
{$ENDREGION}

type
  TfrmProducts = class(TfrmDefault)
    lblPCod: TLabel;
    Label1: TLabel;
    lblPPortal: TLabel;
    edtPId: TEdit;
    edtPName: TEdit;
    edtPPortal: TEdit;
    cdsMainID: TIntegerField;
    cdsMainPORTAL_ID: TIntegerField;
    cdsMainDESCRIPTION: TStringField;
    cdsMainQUANTITY: TIntegerField;
    cdsMainRESERVED_QUANTITY: TIntegerField;
    cdsMainAVAILABLE_PRODUCT: TIntegerField;
    lblId: TLabel;
    lblName: TLabel;
    lblPortalCode: TLabel;
    edtId: TEdit;
    edtDescription: TEdit;
    edtPortalId: TEdit;
    gbHistorico: TGroupBox;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    dsInventory: TDataSource;
    cdsInventory: TClientDataSet;
    cdsInventoryDATETIME: TStringField;
    cdsInventoryTYPE: TStringField;
    cdsInventoryQUANTITY: TIntegerField;
    cdsInventoryQUANTITY_BEFORE: TIntegerField;
    cdsInventoryQUANTITY_AFTER: TIntegerField;
    procedure edtPortalIdChange(Sender: TObject);
  private
    FService: IProductService;
  protected
    procedure fillRecord; override;
    procedure search; override;
    procedure clearFields; override;
    procedure deleteRecord; override;
    procedure persistRecord; override;
  public

    constructor Create(const service: IProductService); reintroduce;
  end;

var
  frmProducts: TfrmProducts;

implementation

{$R *.dfm}

{ TfrmProducts }

procedure TfrmProducts.clearFields;
begin
   inherited;

end;

constructor TfrmProducts.Create(const service: IProductService);
begin
   inherited Create(Application);

   FService := service;
end;

procedure TfrmProducts.deleteRecord;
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

procedure TfrmProducts.edtPortalIdChange(Sender: TObject);
begin
   UpdatedRecord := true;
end;

procedure TfrmProducts.fillRecord;
begin
   inherited;
   CurrentRecord := cdsMainID.AsInteger;

   edtId.Text := CurrentRecord.ToString;
   edtPortalId.Text := cdsMainPORTAL_ID.AsString;
   edtDescription.Text := cdsMainDESCRIPTION.AsString;

   UpdatedRecord := false;
   Inserting := false;
end;

procedure TfrmProducts.persistRecord;
var
   Product: TProduct;
begin
   Product := nil;
   inherited;
   try
      try
         Product := TProduct.Create;
         Product.PortalId := StrToIntDef(edtPortalId.Text, 0);
         Product.Description := Trim(edtDescription.Text);
         if Inserting then
            FService.add(Product)
         else
         begin
            Product.Id := CurrentRecord;
            FService.update(Product);
         end;

         edtId.Text := Product.Id.ToString;
         CurrentRecord := Product.Id;
         UpdatedRecord := false;
         Inserting := false;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      if Assigned(Product) then
         FreeAndNil(Product);

   end;
end;

procedure TfrmProducts.search;
var
   Products: TObjectList<TProduct>;
   Product: TProduct;
begin
   Products := nil;
   try
      try
         Products := FService.search(StrToIntDef(edtPId.Text, 0),
            StrToIntDef(edtPPortal.Text, 0),
            Trim(edtPName.Text));
         TSupport.prepareClientDataSet(cdsMain);
         for Product in Products do
         begin
            cdsMain.Append;
            cdsMainID.AsInteger := Product.Id;
            cdsMainDESCRIPTION.AsString := Product.Description;
            cdsMainPORTAL_ID.AsInteger := Product.PortalId;
            cdsMainQUANTITY.AsInteger := Product.Quantity;
            cdsMainRESERVED_QUANTITY.AsInteger := Product.ReservedQuantity;
            cdsMainAVAILABLE_PRODUCT.AsInteger := Product.AvailableQuantity;
            cdsMain.Post;
         end;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsMain.EnableControls;
      cdsMain.First;

      if Assigned(Products) then
         FreeAndNil(Products);

   end;
end;

end.
