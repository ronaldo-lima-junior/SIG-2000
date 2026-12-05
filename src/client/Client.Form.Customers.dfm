inherited frmCustomers: TfrmCustomers
  Caption = 'SIG 2000 - Clientes'
  ClientWidth = 566
  ExplicitWidth = 582
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControls: TPanel
    Width = 566
    ExplicitWidth = 566
  end
  inherited pcMain: TPageControl
    Width = 556
    ActivePage = tsDetails
    ExplicitWidth = 556
    inherited tsMain: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 548
      ExplicitHeight = 410
      inherited GroupBox1: TGroupBox
        Width = 538
        Font.Color = clWindowText
        ExplicitWidth = 538
        inherited btnSearch: TSpeedButton
          Left = 463
          ExplicitLeft = 463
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
      end
      inherited grdMain: TDBGrid
        Width = 538
        Columns = <
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ID'
            Title.Alignment = taCenter
            Title.Caption = '*'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NAME'
            Title.Alignment = taCenter
            Title.Caption = 'Nome'
            Width = 354
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'PORTAL_CODE'
            Title.Alignment = taCenter
            Title.Caption = 'Portal'
            Width = 99
            Visible = True
          end>
      end
    end
    inherited tsDetails: TTabSheet
      ExplicitLeft = 4
      ExplicitTop = 24
      ExplicitWidth = 548
      ExplicitHeight = 410
      inherited gbData: TGroupBox
        Width = 538
        Height = 90
        ExplicitLeft = 5
        ExplicitTop = 3
        ExplicitWidth = 538
        ExplicitHeight = 90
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
        object edtId: TEdit
          Left = 54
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
        object edtName: TEdit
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
          OnChange = edtPortalCodeChange
        end
        object edtPortalCode: TEdit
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
          OnChange = edtPortalCodeChange
        end
      end
    end
  end
  inherited aclList: TActionList
    Left = 232
    Top = 208
  end
  inherited dsMain: TDataSource
    Left = 273
    Top = 307
  end
  inherited cdsMain: TClientDataSet
    Left = 301
    Top = 303
    object cdsMainID: TIntegerField
      FieldName = 'ID'
    end
    object cdsMainNAME: TStringField
      FieldName = 'NAME'
      Size = 100
    end
    object cdsMainPORTAL_CODE: TIntegerField
      FieldName = 'PORTAL_CODE'
    end
  end
end
