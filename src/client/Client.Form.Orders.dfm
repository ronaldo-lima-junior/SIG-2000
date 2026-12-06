inherited frmOrders: TfrmOrders
  Caption = 'frmOrders'
  ClientHeight = 437
  ClientWidth = 589
  ExplicitWidth = 605
  ExplicitHeight = 476
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControls: TPanel
    Width = 589
    Visible = False
    ExplicitWidth = 589
  end
  inherited pcMain: TPageControl
    Width = 579
    Height = 371
    ExplicitWidth = 579
    inherited tsMain: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 571
      ExplicitHeight = 410
      inherited GroupBox1: TGroupBox
        Width = 561
        ExplicitWidth = 561
        inherited btnSearch: TSpeedButton
          Left = 486
          ExplicitLeft = 486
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
          Width = 31
          Height = 13
          Caption = 'Nome:'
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
          Left = 126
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
        object Label2: TLabel
          Left = 243
          Top = 24
          Width = 37
          Height = 13
          Caption = 'Cliente:'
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
          Left = 54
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
          Left = 54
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
          Left = 171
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
        object edtPCustomerId: TEdit
          Left = 293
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
          TabOrder = 3
        end
      end
      inherited grdMain: TDBGrid
        Width = 561
        Height = 226
        Columns = <
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ID'
            Title.Alignment = taCenter
            Title.Caption = '*'
            Width = 50
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'CUSTOMER_ID'
            Title.Alignment = taRightJustify
            Title.Caption = 'Cliente ID'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CUSTOMER_NAME'
            Title.Alignment = taCenter
            Title.Caption = 'Nome'
            Width = 300
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATETIME'
            Title.Alignment = taCenter
            Title.Caption = 'Cadastro'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TOTAL'
            Title.Alignment = taCenter
            Title.Caption = 'Total'
            Visible = True
          end>
      end
    end
    inherited tsDetails: TTabSheet
      ExplicitTop = 24
      ExplicitWidth = 571
      ExplicitHeight = 343
      inherited gbData: TGroupBox
        Width = 561
        Height = 94
        ExplicitWidth = 561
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
          Width = 31
          Height = 13
          Caption = 'Nome:'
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
          Left = 58
          Top = 24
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
        object edtName: TEdit
          Left = 58
          Top = 53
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
        object edtPortalCode: TEdit
          Left = 175
          Top = 24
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
      object DBGrid1: TDBGrid
        AlignWithMargins = True
        Left = 5
        Top = 103
        Width = 561
        Height = 237
        Margins.Left = 5
        Margins.Right = 5
        Align = alClient
        DataSource = dsItems
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'SEQUENCE'
            Visible = False
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'PRODUCT_ID'
            Title.Alignment = taCenter
            Title.Caption = '*'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRODUCT_DESCRIPTION'
            Title.Alignment = taCenter
            Title.Caption = 'Descri'#231#227'o'
            Width = 300
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'QUANTITY'
            Title.Alignment = taCenter
            Title.Caption = 'Qtde.'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRICE'
            Title.Alignment = taCenter
            Title.Caption = 'Pre'#231'o'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TOTAL'
            Title.Alignment = taCenter
            Title.Caption = 'Total'
            Width = 60
            Visible = True
          end>
      end
    end
  end
  inherited cdsMain: TClientDataSet
    object cdsMainID: TIntegerField
      FieldName = 'ID'
    end
    object cdsMainDATETIME: TDateTimeField
      FieldName = 'DATETIME'
    end
    object cdsMainCUSTOMER_ID: TIntegerField
      FieldName = 'CUSTOMER_ID'
    end
    object cdsMainCUSTOMER_NAME: TStringField
      FieldName = 'CUSTOMER_NAME'
      Size = 100
    end
    object cdsMainTOTAL: TFloatField
      FieldName = 'TOTAL'
    end
  end
  object dsItems: TDataSource
    DataSet = cdsItems
    Left = 433
    Top = 219
  end
  object cdsItems: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 465
    Top = 219
    object cdsItemsSEQUENCE: TIntegerField
      FieldName = 'SEQUENCE'
    end
    object cdsItemsPRODUCT_ID: TIntegerField
      FieldName = 'PRODUCT_ID'
    end
    object cdsItemsPRODUCT_DESCRIPTION: TStringField
      FieldName = 'PRODUCT_DESCRIPTION'
      Size = 120
    end
    object cdsItemsQUANTITY: TIntegerField
      FieldName = 'QUANTITY'
    end
    object cdsItemsPRICE: TFloatField
      FieldName = 'PRICE'
    end
    object cdsItemsTOTAL: TFloatField
      FieldName = 'TOTAL'
    end
  end
end
