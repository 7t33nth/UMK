object VideoForm: TVideoForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1042#1080#1076#1077#1086#1084#1072#1090#1077#1088#1080#1072#1083#1099
  ClientHeight = 596
  ClientWidth = 1068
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
  OnClose = FormClose
  object lbVideos: TListBox
    Left = 16
    Top = 16
    Width = 220
    Height = 450
    ItemHeight = 72
    Style = lbOwnerDrawFixed
    TabOrder = 0
    OnClick = lbVideosClick
    OnDrawItem = lbVideosDrawItem
  end
  object pnlScreen: TPanel
    Left = 252
    Top = 16
    Width = 800
    Height = 450
    BevelOuter = bvNone
    Color = 2103304
    ParentBackground = False
    TabOrder = 1
    Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1074#1080#1076#1077#1086' '#1089#1083#1077#1074#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 16777215
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object tbPos: TTrackBar
    Left = 244
    Top = 472
    Width = 816
    Height = 32
    Max = 100
    Frequency = 1
    TickStyle = tsNone
    TabOrder = 2
    OnChange = tbPosChange
  end
  object btnPlay: TButton
    Left = 252
    Top = 510
    Width = 140
    Height = 38
    Caption = #1057#1084#1086#1090#1088#1077#1090#1100
    TabOrder = 3
    OnClick = btnPlayClick
  end
  object btnStop: TButton
    Left = 400
    Top = 510
    Width = 110
    Height = 38
    Caption = #1057#1090#1086#1087
    TabOrder = 4
    OnClick = btnStopClick
  end
  object btnExternal: TButton
    Left = 520
    Top = 510
    Width = 230
    Height = 38
    Caption = #1054#1090#1082#1088#1099#1090#1100' '#1074' '#1087#1088#1086#1080#1075#1088#1099#1074#1072#1090#1077#1083#1077
    TabOrder = 5
    OnClick = btnExternalClick
  end
  object btnClose: TButton
    Left = 932
    Top = 510
    Width = 120
    Height = 38
    Caption = #1047#1072#1082#1088#1099#1090#1100
    Cancel = True
    ModalResult = 2
    TabOrder = 6
  end
  object lblTime: TLabel
    Left = 252
    Top = 560
    Width = 800
    Height = 22
    AutoSize = False
    Caption = ''
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 7893083
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Transparent = True
    WordWrap = False
  end
  object mpVideo: TMediaPlayer
    Left = 16
    Top = 512
    Width = 29
    Height = 30
    Visible = False
    TabOrder = 7
  end
  object tmVideo: TTimer
    Enabled = False
    Interval = 250
    OnTimer = tmVideoTimer
    Left = 24
    Top = 472
  end
end
