inherited frmProducts: TfrmProducts
  Caption = 'SIG 2000 - Produtos'
  ClientWidth = 664
  ExplicitWidth = 680
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControls: TPanel
    Width = 664
    ExplicitWidth = 664
  end
  inherited pcMain: TPageControl
    Width = 654
    ExplicitWidth = 654
    inherited tsMain: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 646
      ExplicitHeight = 410
      inherited GroupBox1: TGroupBox
        Width = 636
        ExplicitWidth = 636
        inherited btnSearch: TSpeedButton
          Left = 561
          ExplicitLeft = 542
        end
        object lblPCod: TLabel
          Left = 10
          Top = 22
          Width = 27
          Height = 13
          Caption = 'Cod.:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object Label1: TLabel
          Left = 10
          Top = 51
          Width = 35
          Height = 13
          Caption = 'Descr.:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object lblPPortal: TLabel
          Left = 130
          Top = 22
          Width = 32
          Height = 13
          Caption = 'Portal:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object edtPId: TEdit
          Left = 58
          Top = 20
          Width = 59
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumbersOnly = True
          ParentFont = False
          TabOrder = 0
        end
        object edtPName: TEdit
          Left = 58
          Top = 49
          Width = 401
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          MaxLength = 100
          ParentFont = False
          TabOrder = 1
        end
        object edtPPortal: TEdit
          Left = 175
          Top = 20
          Width = 59
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumbersOnly = True
          ParentFont = False
          TabOrder = 2
        end
      end
      inherited grdMain: TDBGrid
        Width = 636
        Columns = <
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ID'
            Title.Alignment = taCenter
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DESCRIPTION'
            Title.Alignment = taCenter
            Title.Caption = 'Descri'#231#227'o'
            Width = 270
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'PORTAL_ID'
            Title.Alignment = taCenter
            Title.Caption = 'Portal'
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'QUANTITY'
            Title.Alignment = taCenter
            Title.Caption = 'Qtde.'
            Width = 70
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'RESERVED_QUANTITY'
            Title.Alignment = taCenter
            Title.Caption = 'Qtde. Reser.'
            Width = 70
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'AVAILABLE_PRODUCT'
            Title.Alignment = taCenter
            Title.Caption = 'Qtde. Disp.'
            Width = 70
            Visible = True
          end>
      end
    end
    inherited tsDetails: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 646
      ExplicitHeight = 410
      inherited gbData: TGroupBox
        Width = 636
        Height = 94
        ExplicitWidth = 636
        ExplicitHeight = 94
        object lblId: TLabel
          Left = 14
          Top = 26
          Width = 27
          Height = 13
          Caption = 'Cod.:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object lblName: TLabel
          Left = 14
          Top = 55
          Width = 35
          Height = 13
          Caption = 'Descr.:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object lblPortalCode: TLabel
          Left = 134
          Top = 26
          Width = 32
          Height = 13
          Caption = 'Portal:'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentColor = False
          ParentFont = False
        end
        object edtId: TEdit
          Left = 62
          Top = 20
          Width = 59
          Height = 21
          Alignment = taCenter
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          NumbersOnly = True
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
        end
        object edtDescription: TEdit
          Left = 62
          Top = 49
          Width = 547
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          MaxLength = 100
          ParentFont = False
          TabOrder = 1
          OnChange = edtPortalIdChange
        end
        object edtPortalId: TEdit
          Left = 179
          Top = 20
          Width = 59
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          NumbersOnly = True
          ParentFont = False
          TabOrder = 2
          OnChange = edtPortalIdChange
        end
      end
      object gbHistorico: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 103
        Width = 640
        Height = 304
        Align = alClient
        Caption = 'Movimenta'#231#227'o de estoque'
        TabOrder = 1
        object Panel1: TPanel
          AlignWithMargins = True
          Left = 7
          Top = 258
          Width = 626
          Height = 41
          Margins.Left = 5
          Margins.Right = 5
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 0
        end
        object DBGrid1: TDBGrid
          AlignWithMargins = True
          Left = 7
          Top = 18
          Width = 626
          Height = 234
          Margins.Left = 5
          Margins.Right = 5
          Align = alClient
          DataSource = dsInventory
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Tahoma'
          TitleFont.Style = []
          Columns = <
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'TYPE'
              Title.Alignment = taCenter
              Title.Caption = 'TIPO'
              Width = 60
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'DATETIME'
              Title.Alignment = taCenter
              Title.Caption = 'Data'
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'QUANTITY_BEFORE'
              Title.Alignment = taCenter
              Title.Caption = 'Qtde. Anterior'
              Width = 105
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QUANTITY'
              Title.Alignment = taCenter
              Title.Caption = 'Quantidade'
              Width = 105
              Visible = True
            end
            item
              Alignment = taCenter
              Expanded = False
              FieldName = 'QUANTITY_AFTER'
              Title.Caption = 'Quantidade Posterior'
              Width = 105
              Visible = True
            end>
        end
      end
    end
  end
  inherited cdsMain: TClientDataSet
    object cdsMainID: TIntegerField
      FieldName = 'ID'
    end
    object cdsMainPORTAL_ID: TIntegerField
      FieldName = 'PORTAL_ID'
    end
    object cdsMainDESCRIPTION: TStringField
      FieldName = 'DESCRIPTION'
      Size = 100
    end
    object cdsMainQUANTITY: TIntegerField
      FieldName = 'QUANTITY'
    end
    object cdsMainRESERVED_QUANTITY: TIntegerField
      FieldName = 'RESERVED_QUANTITY'
    end
    object cdsMainAVAILABLE_PRODUCT: TIntegerField
      FieldName = 'AVAILABLE_PRODUCT'
    end
  end
  object dsInventory: TDataSource
    DataSet = cdsInventory
    Left = 448
    Top = 270
  end
  object cdsInventory: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 476
    Top = 270
    object cdsInventoryDATETIME: TStringField
      FieldName = 'DATETIME'
    end
    object cdsInventoryTYPE: TStringField
      FieldName = 'TYPE'
      Size = 7
    end
    object cdsInventoryQUANTITY: TIntegerField
      FieldName = 'QUANTITY'
    end
    object cdsInventoryQUANTITY_BEFORE: TIntegerField
      FieldName = 'QUANTITY_BEFORE'
    end
    object cdsInventoryQUANTITY_AFTER: TIntegerField
      FieldName = 'QUANTITY_AFTER'
    end
  end
end
