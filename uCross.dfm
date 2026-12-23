object CrossForm: TCrossForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1050#1088#1086#1089#1089#1074#1086#1088#1076
  ClientHeight = 596
  ClientWidth = 1040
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
  OnDestroy = FormDestroy
  object lblClue: TLabel
    Left = 24
    Top = 14
    Width = 992
    Height = 48
    AutoSize = False
    Caption = ''
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 3878930
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    WordWrap = True
    Layout = tlCenter
  end
  object gridCross: TStringGrid
    Left = 24
    Top = 72
    Width = 578
    Height = 442
    DefaultDrawing = False
    FixedCols = 0
    FixedRows = 0
    Options = []
    ScrollBars = ssNone
    BorderStyle = bsNone
    Color = 16316404
    GridLineWidth = 0
    DefaultColWidth = 34
    DefaultRowHeight = 34
    ColCount = 17
    RowCount = 13
    TabOrder = 0
    OnDrawCell = gridCrossDrawCell
    OnSelectCell = gridCrossSelectCell
    OnKeyPress = gridCrossKeyPress
    OnKeyDown = gridCrossKeyDown
  end
  object lblAcross: TLabel
    Left = 622
    Top = 72
    Width = 394
    Height = 24
    AutoSize = False
    Caption = #1055#1086' '#1075#1086#1088#1080#1079#1086#1085#1090#1072#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 9407003
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    WordWrap = False
  end
  object lbAcross: TListBox
    Left = 622
    Top = 98
    Width = 394
    Height = 190
    ItemHeight = 17
    TabOrder = 1
    OnClick = lbAcrossClick
  end
  object lblDown: TLabel
    Left = 622
    Top = 298
    Width = 394
    Height = 24
    AutoSize = False
    Caption = #1055#1086' '#1074#1077#1088#1090#1080#1082#1072#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 9407003
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    WordWrap = False
  end
  object lbDown: TListBox
    Left = 622
    Top = 324
    Width = 394
    Height = 190
    ItemHeight = 17
    TabOrder = 2
    OnClick = lbDownClick
  end
  object btnCheck: TButton
    Left = 24
    Top = 536
    Width = 140
    Height = 40
    Caption = #1055#1088#1086#1074#1077#1088#1080#1090#1100
    TabOrder = 3
    OnClick = btnCheckClick
  end
  object btnLetter: TButton
    Left = 174
    Top = 536
    Width = 160
    Height = 40
    Caption = #1054#1090#1082#1088#1099#1090#1100' '#1073#1091#1082#1074#1091
    TabOrder = 4
    OnClick = btnLetterClick
  end
  object btnClear: TButton
    Left = 344
    Top = 536
    Width = 120
    Height = 40
    Caption = #1054#1095#1080#1089#1090#1080#1090#1100
    TabOrder = 5
    OnClick = btnClearClick
  end
  object lblResult: TLabel
    Left = 480
    Top = 536
    Width = 400
    Height = 40
    AutoSize = False
    Caption = ''
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 3878930
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    WordWrap = True
    Layout = tlCenter
  end
  object btnClose: TButton
    Left = 896
    Top = 536
    Width = 120
    Height = 40
    Caption = #1047#1072#1082#1088#1099#1090#1100
    ModalResult = 2
    TabOrder = 6
  end
end
