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
   Utils.Support,
   Math,
   App.Interfaces.InventoryMovementService,
   App.Entities.InventoryMovement,
   StrUtils;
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
    pnlAddMovement: TPanel;
    DBGrid1: TDBGrid;
    dsInventory: TDataSource;
    cdsInventory: TClientDataSet;
    cdsInventoryDATETIME: TStringField;
    cdsInventoryTYPE: TStringField;
    cdsInventoryQUANTITY: TIntegerField;
    cdsInventoryQUANTITY_BEFORE: TIntegerField;
    cdsInventoryQUANTITY_AFTER: TIntegerField;
    pnlInventoryControls: TPanel;
    btnAdd: TSpeedButton;
    lblTypeInventory: TLabel;
    cmbTypeInventory: TComboBox;
    lblReasonInventory: TLabel;
    edtReasonInventory: TEdit;
    lblQuantityInventory: TLabel;
    edtQuantityInventory: TEdit;
    procedure btnAddClick(Sender: TObject);
    procedure edtPortalIdChange(Sender: TObject);
    procedure edtQuantityInventoryKeyPress(Sender: TObject; var Key: Char);
  private
    FService: IProductService;
    FServiceInventory: IInventoryMovementService;

    procedure addMovement;
    procedure filterInventory;
  protected
    procedure fillRecord; override;
    procedure search; override;
    procedure clearFields; override;
    procedure deleteRecord; override;
    procedure persistRecord; override;
  public

    constructor Create(const service: IProductService; const inventoryService: IInventoryMovementService); reintroduce;
  end;

var
  frmProducts: TfrmProducts;

implementation

{$R *.dfm}

{ TfrmProducts }

procedure TfrmProducts.clearFields;
begin
   inherited;

   btnAdd.Enabled := false;
   edtId.Clear;
   edtDescription.Clear;
   edtPortalId.Clear;
   pnlAddMovement.Visible := false;
   if cdsInventory.Active then
      cdsInventory.Close;

end;

constructor TfrmProducts.Create(const service: IProductService; const inventoryService: IInventoryMovementService);
begin
   inherited Create(Application);

   FService := service;
   FServiceInventory := inventoryService;
end;

procedure TfrmProducts.addMovement;
var
   Movement: TInventoryMovement;
begin
   Movement := nil;
   if not TSupport.askUser(Format('Deseja %s %d unidades do item %s?',
      [IfThen(cmbTypeInventory.ItemIndex = 0, 'adicionar', 'retirar'),
      StrToIntDef(edtQuantityInventory.Text, 0),
      Trim(edtDescription.Text)]), false) then
      Exit;

   try
      try
         Movement := TInventoryMovement.Create;
         Movement.ProductId := CurrentRecord;
         Movement.DateTime := Now;
         Movement.&Type := TMovementType(cmbTypeInventory.ItemIndex);
         Movement.Quantity := StrToIntDef(edtQuantityInventory.Text, 0);
         Movement.Reason := Trim(edtReasonInventory.Text);
         FServiceInventory.add(Movement);

         pnlAddMovement.Hide;
         filterInventory;
      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      if Assigned(Movement) then
         FreeAndNil(Movement);

   end;
end;

procedure TfrmProducts.btnAddClick(Sender: TObject);
begin
   pnlAddMovement.Visible := true;
   cmbTypeInventory.ItemIndex := 0;
   edtReasonInventory.Clear;
   edtQuantityInventory.Clear;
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

procedure TfrmProducts.edtQuantityInventoryKeyPress(Sender: TObject; var Key:
    Char);
begin
   if Key = #13 then
   begin
      Key := #0;
      addMovement;
   end;
end;

procedure TfrmProducts.fillRecord;
begin
   inherited;
   CurrentRecord := cdsMainID.AsInteger;

   edtId.Text := CurrentRecord.ToString;
   edtPortalId.Text := cdsMainPORTAL_ID.AsString;
   edtDescription.Text := cdsMainDESCRIPTION.AsString;
   btnAdd.Enabled := true;
   pnlAddMovement.Visible := false;

   filterInventory;

   UpdatedRecord := false;
   Inserting := false;
end;

procedure TfrmProducts.filterInventory;
var
   Movements: TObjectList<TInventoryMovement>;
   Movement: TInventoryMovement;
begin
   Movements := nil;
   try
      try
         TSupport.prepareClientDataSet(cdsInventory);
         Movements := FServiceInventory.filterByProductId(CurrentRecord);
         if not Assigned(Movements) then
            Exit;

         for Movement in Movements do
         begin
            cdsInventory.Append;
            cdsInventoryDATETIME.AsString := FormatDateTime('dd/mm/yyyy hh:nn', Movement.DateTime);
            cdsInventoryTYPE.AsString := IfThen(Movement.&Type = mtInbound, 'ENTRADA', 'SAÍDA');
            cdsInventoryQUANTITY.AsInteger := Movement.Quantity;
            cdsInventoryQUANTITY_BEFORE.AsInteger := Movement.BeforeQuantity;
            cdsInventoryQUANTITY_AFTER.AsInteger := Movement.AfterQuantity;
            cdsInventory.Post;
         end;

      except
         on E: Exception do
            TSupport.alert(E);

      end;
   finally
      cdsInventory.First;
      cdsInventory.EnableControls;
      if Assigned(Movements) then
         FreeAndNil(Movements);

   end;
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
         btnAdd.Enabled := true;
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

         if not Assigned(Products) then
            Exit;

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
