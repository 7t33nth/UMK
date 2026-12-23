object LoginForm: TLoginForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = #1042#1093#1086#1076' '#1074' '#1091#1095#1077#1073#1085#1080#1082
  ClientHeight = 446
  ClientWidth = 420
  Color = 16316404
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 3878930
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 17
  OnCreate = FormCreate
  OnShow = FormShow
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 420
    Height = 176
    BevelOuter = bvNone
    Color = 4996367
    ParentBackground = False
    Align = alTop
    TabOrder = 0
    object imgLogo: TImage
      Left = 162
      Top = 14
      Width = 96
      Height = 96
      Proportional = True
      Stretch = True
    end
    object lblTitle: TLabel
      Left = 10
      Top = 114
      Width = 400
      Height = 30
      AutoSize = False
      Caption = #1048#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1099#1081' '#1080#1085#1090#1077#1083#1083#1077#1082#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -20
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      WordWrap = False
      Alignment = taCenter
    end
    object lblSub: TLabel
      Left = 10
      Top = 146
      Width = 400
      Height = 20
      AutoSize = False
      Caption = #1059#1095#1077#1073#1085#1086'-'#1084#1077#1090#1086#1076#1080#1095#1077#1089#1082#1080#1081' '#1082#1086#1084#1087#1083#1077#1082#1089' '#183' '#1048#1085#1092#1086#1088#1084#1072#1090#1080#1082#1072', 11 '#1082#1083#1072#1089#1089
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 14668729
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = False
      Alignment = taCenter
    end
  end
  object lblName: TLabel
    Left = 40
    Top = 192
    Width = 340
    Height = 20
    AutoSize = False
    Caption = #1060#1072#1084#1080#1083#1080#1103' '#1080' '#1080#1084#1103
    Transparent = True
    WordWrap = False
  end
  object edName: TEdit
    Left = 40
    Top = 214
    Width = 340
    Height = 25
    MaxLength = 40
    TabOrder = 1
  end
  object lblPass: TLabel
    Left = 40
    Top = 250
    Width = 340
    Height = 20
    AutoSize = False
    Caption = #1055#1072#1088#1086#1083#1100
    Transparent = True
    WordWrap = False
  end
  object edPass: TEdit
    Left = 40
    Top = 272
    Width = 340
    Height = 25
    MaxLength = 20
    PasswordChar = '*'
    TabOrder = 2
  end
  object cbShow: TCheckBox
    Left = 40
    Top = 304
    Width = 340
    Height = 21
    Caption = #1055#1086#1082#1072#1079#1072#1090#1100' '#1087#1072#1088#1086#1083#1100
    TabOrder = 3
    OnClick = cbShowClick
  end
  object lblError: TLabel
    Left = 40
    Top = 332
    Width = 340
    Height = 40
    AutoSize = False
    Caption = ''
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 3096776
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
    WordWrap = True
  end
  object btnOk: TButton
    Left = 40
    Top = 384
    Width = 210
    Height = 38
    Caption = #1042#1086#1081#1090#1080
    Default = True
    TabOrder = 4
    OnClick = btnOkClick
  end
  object btnExit: TButton
    Left = 262
    Top = 384
    Width = 118
    Height = 38
    Caption = #1042#1099#1093#1086#1076
    Cancel = True
    ModalResult = 2
    TabOrder = 5
  end
end
