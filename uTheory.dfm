object TheoryForm: TTheoryForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize, biMaximize]
  BorderStyle = bsSizeable
  Caption = #1058#1077#1086#1088#1080#1103
  ClientHeight = 680
  ClientWidth = 1064
  Color = 16316404
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 3878930
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 17
  Constraints.MinHeight = 480
  Constraints.MinWidth = 1080
  KeyPreview = True
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnMouseWheel = FormMouseWheel
  object pnlLeft: TPanel
    Left = 0
    Top = 0
    Width = 276
    Height = 680
    BevelOuter = bvNone
    Color = 16777215
    ParentBackground = False
    Align = alLeft
    TabOrder = 0
    object lbParas: TListBox
      Left = 0
      Top = 0
      Width = 276
      Height = 540
      Align = alClient
      BorderStyle = bsNone
      ItemHeight = 64
      Style = lbOwnerDrawFixed
      TabOrder = 0
      OnClick = lbParasClick
      OnDrawItem = lbParasDrawItem
    end
    object pnlActions: TPanel
      Left = 0
      Top = 540
      Width = 276
      Height = 140
      BevelOuter = bvNone
      Color = 16777215
      ParentBackground = False
      Align = alBottom
      TabOrder = 1
      object cbDone: TCheckBox
        Left = 16
        Top = 8
        Width = 244
        Height = 21
        Caption = #1055#1072#1088#1072#1075#1088#1072#1092' '#1080#1079#1091#1095#1077#1085
        TabOrder = 0
        OnClick = cbDoneClick
      end
      object btnTasks: TButton
        Left = 16
        Top = 42
        Width = 244
        Height = 36
        Caption = #1047#1072#1076#1072#1085#1080#1103' '#1082' '#1087#1072#1088#1072#1075#1088#1072#1092#1091
        TabOrder = 1
        OnClick = btnTasksClick
      end
      object btnVideo: TButton
        Left = 16
        Top = 86
        Width = 244
        Height = 36
        Caption = #1042#1080#1076#1077#1086' '#1082' '#1087#1072#1088#1072#1075#1088#1072#1092#1091
        TabOrder = 2
        OnClick = btnVideoClick
      end
    end
  end
  object pnlRight: TPanel
    Left = 276
    Top = 0
    Width = 788
    Height = 680
    BevelOuter = bvNone
    Color = 16777215
    ParentBackground = False
    Align = alClient
    TabOrder = 1
    object pnlTools: TPanel
      Left = 0
      Top = 0
      Width = 788
      Height = 48
      BevelOuter = bvNone
      Color = 16316404
      ParentBackground = False
      Align = alTop
      TabOrder = 0
      object btnPrev: TButton
        Left = 16
        Top = 8
        Width = 100
        Height = 32
        Caption = #1053#1072#1079#1072#1076
        TabOrder = 0
        OnClick = btnPrevClick
      end
      object btnNext: TButton
        Left = 122
        Top = 8
        Width = 100
        Height = 32
        Caption = #1044#1072#1083#1077#1077
        TabOrder = 1
        OnClick = btnNextClick
      end
      object lblPos: TLabel
        Left = 240
        Top = 15
        Width = 200
        Height = 20
        AutoSize = False
        Caption = ''
        Transparent = True
        WordWrap = False
      end
      object lblSize: TLabel
        Left = 520
        Top = 15
        Width = 120
        Height = 20
        AutoSize = False
        Caption = #1056#1072#1079#1084#1077#1088' '#1090#1077#1082#1089#1090#1072
        Transparent = True
        WordWrap = False
      end
      object btnSmaller: TButton
        Left = 640
        Top = 8
        Width = 44
        Height = 32
        Caption = #1040#8211
        TabOrder = 2
        OnClick = btnSmallerClick
      end
      object btnBigger: TButton
        Left = 690
        Top = 8
        Width = 44
        Height = 32
        Caption = #1040'+'
        TabOrder = 3
        OnClick = btnBiggerClick
      end
    end
    object sbText: TScrollBox
      Left = 0
      Top = 48
      Width = 788
      Height = 632
      Align = alClient
      BorderStyle = bsNone
      HorzScrollBar.Visible = False
      VertScrollBar.Tracking = True
      Color = 16777215
      ParentColor = False
      TabOrder = 1
    end
  end
end
