object MainForm: TMainForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1059#1052#1050' '#171#1048#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1099#1081' '#1080#1085#1090#1077#1083#1083#1077#1082#1090#187' '#183' '#1048#1085#1092#1086#1088#1084#1072#1090#1080#1082#1072', 11 '#1082#1083#1072#1089#1089
  ClientHeight = 632
  ClientWidth = 1000
  Color = 16316404
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 3878930
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 17
  Menu = MainMenu1
  OnCreate = FormCreate
  OnShow = FormShow
  object pnlSide: TPanel
    Left = 0
    Top = 0
    Width = 230
    Height = 632
    BevelOuter = bvNone
    Color = 4996367
    ParentBackground = False
    Align = alLeft
    TabOrder = 0
    object imgLogo: TImage
      Left = 20
      Top = 20
      Width = 64
      Height = 64
      Proportional = True
      Stretch = True
    end
    object lblSide1: TLabel
      Left = 96
      Top = 26
      Width = 130
      Height = 26
      AutoSize = False
      Caption = #1048#1085#1092#1086#1088#1084#1072#1090#1080#1082#1072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      WordWrap = False
    end
    object lblSide2: TLabel
      Left = 96
      Top = 52
      Width = 130
      Height = 22
      AutoSize = False
      Caption = '11 '#1082#1083#1072#1089#1089
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 14668729
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = False
    end
    object lblNavTheory: TLabel
      Left = 0
      Top = 112
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1058#1077#1086#1088#1080#1103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 1
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavTasks: TLabel
      Left = 0
      Top = 156
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1047#1072#1076#1072#1085#1080#1103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 2
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavVideo: TLabel
      Left = 0
      Top = 200
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1042#1080#1076#1077#1086
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 3
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavTest: TLabel
      Left = 0
      Top = 244
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1058#1077#1089#1090
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 4
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavCross: TLabel
      Left = 0
      Top = 288
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1050#1088#1086#1089#1089#1074#1086#1088#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 5
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavAbout: TLabel
      Left = 0
      Top = 332
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1054' '#1087#1088#1086#1075#1088#1072#1084#1084#1077
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 6
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblNavExit: TLabel
      Left = 0
      Top = 376
      Width = 230
      Height = 44
      AutoSize = False
      Caption = '       '#1042#1099#1093#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 16777215
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
      WordWrap = False
      Layout = tlCenter
      Color = 4996367
      ParentColor = False
      Tag = 7
      OnClick = NavClick
      OnMouseEnter = NavEnter
      OnMouseLeave = NavLeave
    end
    object lblUser: TLabel
      Left = 20
      Top = 572
      Width = 196
      Height = 44
      AutoSize = False
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 14668729
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = True
    end
  end
  object imgBanner: TImage
    Left = 230
    Top = 0
    Width = 770
    Height = 206
    Proportional = True
    Stretch = True
  end
  object lblContents: TLabel
    Left = 254
    Top = 218
    Width = 500
    Height = 30
    AutoSize = False
    Caption = #1057#1086#1076#1077#1088#1078#1072#1085#1080#1077' '#1088#1072#1079#1076#1077#1083#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 3878930
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
    WordWrap = False
  end
  object gridContents: TStringGrid
    Left = 254
    Top = 254
    Width = 722
    Height = 302
    DefaultDrawing = False
    FixedCols = 0
    FixedRows = 0
    Options = [goVertLine, goHorzLine, goRowSelect]
    ScrollBars = ssNone
    BorderStyle = bsNone
    Color = 16316404
    ColCount = 2
    RowCount = 10
    DefaultRowHeight = 29
    TabOrder = 1
    OnDblClick = gridContentsDblClick
    OnDrawCell = gridContentsDrawCell
  end
  object cbMusic: TCheckBox
    Left = 254
    Top = 586
    Width = 200
    Height = 21
    Caption = #1060#1086#1085#1086#1074#1072#1103' '#1084#1091#1079#1099#1082#1072
    Checked = True
    State = cbChecked
    TabOrder = 2
    OnClick = cbMusicClick
  end
  object lblHint: TLabel
    Left = 460
    Top = 586
    Width = 330
    Height = 20
    AutoSize = False
    Caption = #1044#1074#1086#1081#1085#1086#1081' '#1097#1077#1083#1095#1086#1082' '#1087#1086' '#1089#1090#1088#1086#1082#1077' '#1086#1090#1082#1088#1099#1074#1072#1077#1090' '#1088#1072#1079#1076#1077#1083
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 7893083
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
    WordWrap = False
  end
  object btnStart: TButton
    Left = 806
    Top = 576
    Width = 170
    Height = 38
    Caption = #1053#1072#1095#1072#1090#1100' '#1080#1079#1091#1095#1077#1085#1080#1077
    TabOrder = 3
    OnClick = btnStartClick
  end
  object mpMusic: TMediaPlayer
    Left = 560
    Top = 2
    Width = 253
    Height = 30
    Visible = False
    TabOrder = 4
    OnNotify = mpMusicNotify
  end
  object MainMenu1: TMainMenu
    AutoHotkeys = maManual
    Left = 880
    Top = 16
    object miBook: TMenuItem
      Caption = #1059#1095#1077#1073#1085#1080#1082
      object miTheory: TMenuItem
        Caption = #1058#1077#1086#1088#1080#1103
        object miPara1: TMenuItem
          Tag = 1
          Caption = #167'1. '#1063#1090#1086' '#1090#1072#1082#1086#1077' '#1080#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1099#1081' '#1080#1085#1090#1077#1083#1083#1077#1082#1090
          OnClick = miParaClick
        end
        object miPara2: TMenuItem
          Tag = 2
          Caption = #167'2. '#1057#1092#1077#1088#1099' '#1087#1088#1080#1084#1077#1085#1077#1085#1080#1103' '#1080#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1086#1075#1086' '#1080#1085#1090#1077#1083#1083#1077#1082#1090#1072
          OnClick = miParaClick
        end
        object miPara3: TMenuItem
          Tag = 3
          Caption = #167'3. '#1052#1072#1096#1080#1085#1085#1086#1077' '#1086#1073#1091#1095#1077#1085#1080#1077
          OnClick = miParaClick
        end
        object miPara4: TMenuItem
          Tag = 4
          Caption = #167'4. '#1053#1077#1081#1088#1086#1085#1099' '#1080' '#1089#1080#1085#1072#1087#1089#1099'. '#1048#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1099#1081' '#1085#1077#1081#1088#1086#1085
          OnClick = miParaClick
        end
        object miPara5: TMenuItem
          Tag = 5
          Caption = #167'5. '#1053#1077#1081#1088#1086#1085#1085#1099#1077' '#1089#1077#1090#1080' '#1080' '#1080#1093' '#1086#1073#1091#1095#1077#1085#1080#1077
          OnClick = miParaClick
        end
        object miPara6: TMenuItem
          Tag = 6
          Caption = #167'6. '#1055#1088#1086#1077#1082#1090#1080#1088#1086#1074#1072#1085#1080#1077' '#1085#1077#1081#1088#1086#1085#1085#1086#1081' '#1089#1077#1090#1080' '#1074' '#1090#1072#1073#1083#1080#1094#1077
          OnClick = miParaClick
        end
      end
      object miTasks: TMenuItem
        Tag = 2
        Caption = #1047#1072#1076#1072#1085#1080#1103
        ShortCut = 114
        OnClick = NavClick
      end
      object miVideo: TMenuItem
        Tag = 3
        Caption = #1042#1080#1076#1077#1086
        ShortCut = 115
        OnClick = NavClick
      end
      object miLine: TMenuItem
        Caption = '-'
      end
      object miExit: TMenuItem
        Tag = 7
        Caption = #1042#1099#1093#1086#1076
        OnClick = NavClick
      end
    end
    object miCheck: TMenuItem
      Caption = #1055#1088#1086#1074#1077#1088#1082#1072' '#1079#1085#1072#1085#1080#1081
      object miTest: TMenuItem
        Tag = 4
        Caption = #1058#1077#1089#1090
        ShortCut = 116
        OnClick = NavClick
      end
      object miCross: TMenuItem
        Tag = 5
        Caption = #1050#1088#1086#1089#1089#1074#1086#1088#1076
        ShortCut = 117
        OnClick = NavClick
      end
    end
    object miOptions: TMenuItem
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
      object miMusic: TMenuItem
        Caption = #1060#1086#1085#1086#1074#1072#1103' '#1084#1091#1079#1099#1082#1072
        Checked = True
        OnClick = miMusicClick
      end
    end
    object miHelp: TMenuItem
      Caption = #1057#1087#1088#1072#1074#1082#1072
      object miAbout: TMenuItem
        Tag = 6
        Caption = #1054' '#1087#1088#1086#1075#1088#1072#1084#1084#1077
        ShortCut = 112
        OnClick = NavClick
      end
    end
  end
end
