object Form1: TForm1
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Hash'
  ClientHeight = 522
  ClientWidth = 783
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object Label16: TLabel
    Left = 229
    Top = 472
    Width = 31
    Height = 15
    Caption = 'Case :'
  end
  object Label17: TLabel
    Left = 373
    Top = 472
    Width = 50
    Height = 15
    Caption = 'Unicode :'
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 48
    Width = 767
    Height = 65
    Caption = ' Calculate '
    TabOrder = 0
    object Label1: TLabel
      Left = 47
      Top = 29
      Width = 37
      Height = 15
      Caption = 'String :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 330
      Top = 29
      Width = 24
      Height = 15
      Caption = 'File :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton2: TSpeedButton
      Left = 736
      Top = 24
      Width = 23
      Height = 22
      Hint = 'any file..'
      Flat = True
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton2Click
    end
    object Edit1: TEdit
      Left = 90
      Top = 26
      Width = 215
      Height = 23
      TabStop = False
      TabOrder = 0
      OnChange = Edit1Change
      OnKeyPress = Edit1KeyPress
    end
    object Edit9: TEdit
      Left = 360
      Top = 26
      Width = 370
      Height = 23
      TabStop = False
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 783
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    Caption = 'Hash file & string'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -32
    Font.Name = 'Impact'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 779
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 119
    Width = 767
    Height = 330
    Caption = ' Hash '
    TabOrder = 2
    object Label2: TLabel
      Left = 37
      Top = 59
      Width = 47
      Height = 15
      Caption = 'SHA224 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton1: TSpeedButton
      Left = 736
      Top = 28
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton1Click
    end
    object Label3: TLabel
      Left = 37
      Top = 88
      Width = 47
      Height = 15
      Caption = 'SHA256 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 37
      Top = 117
      Width = 47
      Height = 15
      Caption = 'SHA384 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 37
      Top = 146
      Width = 47
      Height = 15
      Caption = 'SHA512 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 53
      Top = 233
      Width = 31
      Height = 15
      Caption = 'MD5 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 49
      Top = 30
      Width = 35
      Height = 15
      Caption = 'SHA1 :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 22
      Top = 262
      Width = 62
      Height = 15
      Caption = 'FNV 32-bit :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 380
      Top = 262
      Width = 34
      Height = 15
      Caption = 'Value :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 16
      Top = 291
      Width = 68
      Height = 15
      Caption = 'Bob Jenkins :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 369
      Top = 291
      Width = 45
      Height = 15
      Caption = 'Value A :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 8
      Top = 175
      Width = 76
      Height = 15
      Caption = 'SHA512 (224) :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 8
      Top = 204
      Width = 76
      Height = 15
      Caption = 'SHA512 (256) :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 574
      Top = 291
      Width = 44
      Height = 15
      Caption = 'Value B :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object SpeedButton3: TSpeedButton
      Left = 736
      Top = 56
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton3Click
    end
    object SpeedButton4: TSpeedButton
      Left = 736
      Top = 84
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton4Click
    end
    object SpeedButton5: TSpeedButton
      Left = 736
      Top = 115
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton5Click
    end
    object SpeedButton6: TSpeedButton
      Left = 736
      Top = 143
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton6Click
    end
    object SpeedButton7: TSpeedButton
      Left = 736
      Top = 173
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton7Click
    end
    object SpeedButton8: TSpeedButton
      Left = 736
      Top = 201
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton8Click
    end
    object SpeedButton9: TSpeedButton
      Left = 736
      Top = 229
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton9Click
    end
    object SpeedButton10: TSpeedButton
      Left = 736
      Top = 257
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton10Click
    end
    object SpeedButton11: TSpeedButton
      Left = 736
      Top = 288
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton11Click
    end
    object SpeedButton12: TSpeedButton
      Left = 545
      Top = 288
      Width = 23
      Height = 22
      Flat = True
    end
    object SpeedButton13: TSpeedButton
      Left = 335
      Top = 260
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton13Click
    end
    object SpeedButton14: TSpeedButton
      Left = 335
      Top = 288
      Width = 23
      Height = 22
      Flat = True
      OnClick = SpeedButton14Click
    end
    object Edit2: TEdit
      Left = 90
      Top = 56
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 0
    end
    object Edit3: TEdit
      Left = 90
      Top = 85
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 1
    end
    object Edit4: TEdit
      Left = 90
      Top = 114
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 2
    end
    object Edit5: TEdit
      Left = 90
      Top = 143
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 3
    end
    object Edit6: TEdit
      Left = 90
      Top = 172
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 4
    end
    object Edit7: TEdit
      Left = 90
      Top = 201
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 5
    end
    object Edit8: TEdit
      Left = 90
      Top = 230
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 6
    end
    object Edit10: TEdit
      Left = 90
      Top = 27
      Width = 640
      Height = 23
      TabStop = False
      TabOrder = 7
    end
    object Edit11: TEdit
      Left = 90
      Top = 259
      Width = 239
      Height = 23
      TabStop = False
      TabOrder = 8
    end
    object Edit12: TEdit
      Left = 420
      Top = 259
      Width = 310
      Height = 23
      TabStop = False
      TabOrder = 9
    end
    object Edit13: TEdit
      Left = 90
      Top = 288
      Width = 239
      Height = 23
      TabStop = False
      TabOrder = 10
    end
    object Edit14: TEdit
      Left = 420
      Top = 288
      Width = 121
      Height = 23
      TabStop = False
      TabOrder = 11
    end
    object Edit15: TEdit
      Left = 624
      Top = 288
      Width = 106
      Height = 23
      TabStop = False
      TabOrder = 12
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 503
    Width = 783
    Height = 19
    Panels = <
      item
        Text = 'Path :'
        Width = 40
      end
      item
        Width = 500
      end
      item
        Text = 'Size :'
        Width = 40
      end
      item
        Text = '0 bytes'
        Width = 50
      end>
    ExplicitTop = 502
    ExplicitWidth = 779
  end
  object CheckBox1: TCheckBox
    Left = 16
    Top = 472
    Width = 66
    Height = 17
    TabStop = False
    Caption = 'Stay top'
    TabOrder = 4
    OnClick = CheckBox1Click
  end
  object ComboBox1: TComboBox
    Left = 266
    Top = 469
    Width = 80
    Height = 23
    Style = csDropDownList
    ItemIndex = 1
    TabOrder = 5
    TabStop = False
    Text = 'Lower'
    OnChange = ComboBox1Change
    Items.Strings = (
      'Upper'
      'Lower')
  end
  object Button1: TButton
    Left = 663
    Top = 468
    Width = 75
    Height = 25
    Caption = 'Export'
    TabOrder = 6
    TabStop = False
    OnClick = Button1Click
  end
  object ComboBox2: TComboBox
    Left = 428
    Top = 469
    Width = 80
    Height = 23
    Style = csDropDownList
    ItemIndex = 1
    TabOrder = 7
    TabStop = False
    Text = 'UTF-8'
    Items.Strings = (
      'Default'
      'UTF-8')
  end
  object Button2: TButton
    Left = 582
    Top = 468
    Width = 75
    Height = 25
    Caption = 'Clear'
    TabOrder = 8
    TabStop = False
    OnClick = Button2Click
  end
  object OpenDialog1: TOpenDialog
    Filter = 'All files (*.*)|*.*'
    Left = 88
    Top = 16
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'ini'
    Filter = 'Ini files (*.ini)|*.ini'
    Left = 176
    Top = 16
  end
  object ImageList1: TImageList
    Left = 256
    Top = 16
    Bitmap = {
      494C010102000800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A56F6F00A56F6F00A56F6F00A56F6F00A56F6F00A56F6F00A56F
      6F00A56F6F00A56F6F00A56F6F0000000000000000000274AC000274AC000274
      AC000274AC000274AC000274AC000274AC000274AC000274AC000274AC000274
      AC000274AC000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A56F6F00FEFEFC00FEFEFE00FEFEFC00FEFEFC00FEFEFC00FEFE
      FC00FEFEFC00FEFEFC00A56F6F00000000000274AC00138AC40056B6E1006ACB
      F8004BBFF7004ABFF7004ABFF7004ABFF7004ABFF6004ABFF7004ABFF6004BC0
      F7002398CC000C81BA0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A56F6F00FEFAF6009E6458009E6458009E6458009E6458009E64
      58009E645800FEFAF600A56F6F00000000000274AC0033AAE0002392C40089D9
      FA0054C7F80054C7F70053C7F80054C7F70054C7F80054C7F80054C7F80053C7
      F700279DCE00BAEBEF000274AC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A56F6F00FEF6EF00FEF8F300FEF6EF00FEF6EF00FEF6EF00FEF6
      EF00FEF6EF00FEF6EF00A56F6F00000000000274AC0057CAF8000274AC0099E2
      FB005ED1FA005ED1FA005ED1FA005ED1FA005ED1FA005FD1FA005ED1F8005ED1
      F8002CA1CE00BAEBEF000274AC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00A56F6F00A56F6F00A56F
      6F00A56F6F00A56F6F00FEF3E7009E6458009E6458009E6458009E6458009E64
      58009E645800FEF3E700A56F6F00000000000274AC005ED3FA000B81B70082D5
      EF0079E0FB006ADCFA0069DCFB0069DCFB006ADCFB0069DCFB0069DCFA006ADD
      FB002FA6CF00BAEBEF00097EB400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FEFEFC00FEFEFE00FEFE
      FC00FEFEFC00A56F6F00FEEFE100FFF0E300FEEFE100FEEFE100FEEFE100FEEF
      E100FEEFE100FEEFE100A56F6F00000000000274AC0068DAFB002BA4D1004AB1
      D70096EBFB0074E5FB0074E5FB0074E5FC0074E5FC0074E5FB0074E5FC0074E5
      FB0033A9CF00BAEBEF00BAEBEF000274AC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FEFAF6009E6458009E64
      58009E645800A56F6F00FFEBDA009E6458009E6458009E6458009E6458009E64
      58009E645800FFEBDA00A56F6F00000000000274AC0070E3FB005CD1EF001184
      B700FEFFFF00B8F4FC00BAF4FC00BAF4FC00BAF4FE00B8F4FE00BAF4FC00B8F4
      FE0083C9DE00E3FEFE00C5EFF6000274AC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FEF6EF00FEF8F300FEF6
      EF00FEF6EF00A56F6F00FFE7D300FFE7D300FFE7D300FFE7D300FFE7D300E2C9
      BA00E0CABA00CBB5A700A56F6F00000000000274AC007AEBFE007AEBFC000A7F
      B5000274AC000274AC000274AC000274AC000274AC000274AC000274AC000274
      AC000274AC000274AC000274AC000274AC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FEF3E7009E6458009E64
      58009E645800A56F6F00FFE5CC00FFE3CB00FFE5CC00FFE5CC00FFE5CC00B495
      9100B5969200BFA19C00BF818100000000000274AC0083F2FE0082F3FE0082F3
      FE0083F2FC0083F3FE0082F3FE0083F2FE0082F3FC0083F2FE0082F3FE0082F3
      FE00036FA7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FEEFE100FFF0E300FEEF
      E100FEEFE100A56F6F00FFE1C500FFE1C500FFE1C500FFE1C500FADCC100B697
      9300FEFEFE00BF81810000000000000000000274AC00FEFEFE0089FAFF0089FA
      FE0089FAFE008AF8FE008AFAFE0089F8FE008AFAFE008AFAFF0089FAFF008AFA
      FF00036FA7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FFEBDA009E6458009E64
      58009E645800A56F6F00FFDEC100FFDEC100FFDEC100FFDEC100E2C1AD00C5A7
      A000BF818100000000000000000000000000000000000274AC00FEFEFE008FFE
      FF008FFEFF008FFEFF000274AC000274AC000274AC000274AC000274AC000274
      AC00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FFE7D300FFE7D300FFE7
      D300FFE7D300A56F6F00A56F6F00A56F6F00A56F6F00A56F6F00A56F6F00BF81
      81000000000000000000000000000000000000000000000000000274AC000274
      AC000274AC000274AC0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FFE5CC00FFE3CB00FFE5
      CC00FFE5CC00FFE5CC00B4959100B5969200BFA19C00BF818100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FFE1C500FFE1C500FFE1
      C500FFE1C500FADCC100B6979300FEFEFE00BF81810000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00FFDEC100FFDEC100FFDE
      C100FFDEC100E2C1AD00C5A7A000BF8181000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A56F6F00A56F6F00A56F6F00A56F
      6F00A56F6F00A56F6F00BF818100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00F801800700000000F801000300000000
      F801000100000000F80100010000000000010001000000000001000000000000
      0001000000000000000100000000000000010007000000000003000700000000
      0007800F00000000000FC3FF00000000003FFFFF00000000007FFFFF00000000
      00FFFFFF0000000001FFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
end
