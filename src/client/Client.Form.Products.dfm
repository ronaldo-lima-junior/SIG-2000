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
        ExplicitLeft = 15
        ExplicitTop = 0
        ExplicitWidth = 636
        ExplicitHeight = 94
        object lblId: TLabel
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
        object lblName: TLabel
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
        object lblPortalCode: TLabel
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
        object edtId: TEdit
          Left = 58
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
          Left = 58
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
        object pnlAddMovement: TPanel
          AlignWithMargins = True
          Left = 7
          Top = 260
          Width = 626
          Height = 39
          Margins.Left = 5
          Margins.Right = 5
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 0
          Visible = False
          object lblTypeInventory: TLabel
            Left = 5
            Top = 12
            Width = 24
            Height = 13
            Caption = 'Tipo:'
          end
          object lblReasonInventory: TLabel
            Left = 125
            Top = 12
            Width = 36
            Height = 13
            Caption = 'Motivo:'
          end
          object lblQuantityInventory: TLabel
            Left = 486
            Top = 12
            Width = 32
            Height = 13
            Caption = 'Qtde.:'
          end
          object cmbTypeInventory: TComboBox
            Left = 42
            Top = 10
            Width = 70
            Height = 21
            Style = csDropDownList
            ItemIndex = 0
            TabOrder = 0
            Text = 'ENTRADA'
            Items.Strings = (
              'ENTRADA'
              'SA'#205'DA')
          end
          object edtReasonInventory: TEdit
            Left = 174
            Top = 10
            Width = 299
            Height = 21
            CharCase = ecUpperCase
            MaxLength = 200
            TabOrder = 1
          end
          object edtQuantityInventory: TEdit
            Left = 531
            Top = 10
            Width = 94
            Height = 21
            NumbersOnly = True
            TabOrder = 2
            OnKeyPress = edtQuantityInventoryKeyPress
          end
        end
        object DBGrid1: TDBGrid
          AlignWithMargins = True
          Left = 7
          Top = 44
          Width = 626
          Height = 210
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
              Title.Caption = 'Tipo'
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
              Alignment = taCenter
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
        object pnlInventoryControls: TPanel
          AlignWithMargins = True
          Left = 5
          Top = 18
          Width = 630
          Height = 20
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object btnAdd: TSpeedButton
            AlignWithMargins = True
            Left = 0
            Top = 0
            Width = 23
            Height = 20
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Align = alLeft
            Enabled = False
            Flat = True
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000101000201010106010101060101
              0002000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000A06031E1B100A531B100A530A06
              041E000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000140C073E392314AD392215AC140C
              083E000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000150D08403C2517B73C2417B6150D
              0840000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000110B0635382215A9382215A9110B
              0735000000000000000000000000000000000000000000000000000000000100
              00030A06031E140C083D160D0842140D083E23150D6D3E2516BE3E2516BE2415
              0E6D140D083E160D0842150C083D0A06041E0100000200000000000000000201
              01071B100A52392215AA3C2517B5382315AB3F2617C14A2B1AE64A2B1AE63F26
              17C1382315AB3C2515B53A2215AA1B100A520201010600000000000000000201
              01071B100A52392216AA3C2417B6382215AB402518C24B2B1AE64A2B1AE63E25
              18C2382215AB3C2415B6392215AA1B100A520201010600000000000000000100
              00030A06041E150C083D160D0841150C083E24150D6D3F2516BF3E2516BE2315
              0E6D150C083E160D0841140C073D0A06041E0100000200000000000000000000
              000000000000000000000000000000000000110B0635382215AA382215A9110B
              0735000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000150D08403C2517B73D2417B6150D
              0840000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000000000150C083E392216AD392214AD140C
              083E000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000A06041E1B100A531B100A530906
              041E000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000100000202010007020101070100
              0002000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000}
            OnClick = btnAddClick
            ExplicitLeft = 36
            ExplicitTop = 20
            ExplicitHeight = 22
          end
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
