object TestForm: TTestForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1058#1077#1089#1090' '#1087#1086' '#1088#1072#1079#1076#1077#1083#1091
  ClientHeight = 610
  ClientWidth = 920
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
  object pnlQuiz: TPanel
    Left = 0
    Top = 0
    Width = 920
    Height = 610
    BevelOuter = bvNone
    Color = 16316404
    ParentBackground = False
    Align = alClient
    TabOrder = 0
    object pnlHead: TPanel
      Left = 0
      Top = 0
      Width = 920
      Height = 56
      BevelOuter = bvNone
      Color = 4996367
      ParentBackground = False
      Align = alTop
      TabOrder = 0
      object lblCounter: TLabel
        Left = 24
        Top = 14
        Width = 300
        Height = 28
        AutoSize = False
        Caption = ''
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 16777215
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
      end
      object pbTest: TProgressBar
        Left = 620
        Top = 20
        Width = 276
        Height = 16
        Max = 20
        TabOrder = 0
      end
    end
    object gridMap: TStringGrid
      Left = 24
      Top = 70
      Width = 872
      Height = 31
      DefaultDrawing = False
      FixedCols = 0
      FixedRows = 0
      Options = [goVertLine, goHorzLine]
      ScrollBars = ssNone
      BorderStyle = bsNone
      Color = 16316404
      ColCount = 20
      RowCount = 1
      DefaultColWidth = 42
      DefaultRowHeight = 31
      TabOrder = 1
      OnDrawCell = gridMapDrawCell
      OnSelectCell = gridMapSelectCell
    end
    object lblQuestion: TLabel
      Left = 24
      Top = 120
      Width = 872
      Height = 64
      AutoSize = False
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -17
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      WordWrap = True
      ShowAccelChar = False
    end
    object imgQuestion: TImage
      Left = 476
      Top = 196
      Width = 420
      Height = 300
      Proportional = True
      Stretch = True
    end
    object rb1: TRadioButton
      Left = 28
      Top = 200
      Width = 868
      Height = 30
      Tag = 0
      TabOrder = 2
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object rb2: TRadioButton
      Left = 28
      Top = 244
      Width = 868
      Height = 30
      Tag = 1
      TabOrder = 3
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object rb3: TRadioButton
      Left = 28
      Top = 288
      Width = 868
      Height = 30
      Tag = 2
      TabOrder = 4
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object rb4: TRadioButton
      Left = 28
      Top = 332
      Width = 868
      Height = 30
      Tag = 3
      TabOrder = 5
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object rb5: TRadioButton
      Left = 28
      Top = 376
      Width = 868
      Height = 30
      Tag = 4
      TabOrder = 6
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cb1: TCheckBox
      Left = 28
      Top = 200
      Width = 868
      Height = 30
      Tag = 0
      TabOrder = 7
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cb2: TCheckBox
      Left = 28
      Top = 244
      Width = 868
      Height = 30
      Tag = 1
      TabOrder = 8
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cb3: TCheckBox
      Left = 28
      Top = 288
      Width = 868
      Height = 30
      Tag = 2
      TabOrder = 9
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cb4: TCheckBox
      Left = 28
      Top = 332
      Width = 868
      Height = 30
      Tag = 3
      TabOrder = 10
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object cb5: TCheckBox
      Left = 28
      Top = 376
      Width = 868
      Height = 30
      Tag = 4
      TabOrder = 11
      OnClick = AnswerClick
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblNote: TLabel
      Left = 24
      Top = 512
      Width = 872
      Height = 24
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
    object btnPrev: TButton
      Left = 24
      Top = 550
      Width = 130
      Height = 40
      Caption = #1053#1072#1079#1072#1076
      TabOrder = 12
      OnClick = btnPrevClick
    end
    object btnNext: TButton
      Left = 164
      Top = 550
      Width = 130
      Height = 40
      Caption = #1044#1072#1083#1077#1077
      TabOrder = 13
      Default = True
      OnClick = btnNextClick
    end
    object btnFinish: TButton
      Left = 716
      Top = 550
      Width = 180
      Height = 40
      Caption = #1047#1072#1074#1077#1088#1096#1080#1090#1100' '#1090#1077#1089#1090
      TabOrder = 14
      OnClick = btnFinishClick
    end
  end
  object pnlResult: TPanel
    Left = 0
    Top = 0
    Width = 920
    Height = 610
    BevelOuter = bvNone
    Color = 16316404
    ParentBackground = False
    Align = alClient
    TabOrder = 1
    Visible = False
    object lblPercent: TLabel
      Left = 24
      Top = 14
      Width = 210
      Height = 72
      AutoSize = False
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9407003
      Font.Height = -53
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      WordWrap = False
    end
    object lblMark: TLabel
      Left = 244
      Top = 20
      Width = 650
      Height = 34
      AutoSize = False
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 3878930
      Font.Height = -21
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      WordWrap = False
    end
    object lblVerdict: TLabel
      Left = 244
      Top = 56
      Width = 650
      Height = 24
      AutoSize = False
      Caption = ''
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 7893083
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = True
      WordWrap = False
    end
    object gridReview: TStringGrid
      Left = 24
      Top = 100
      Width = 872
      Height = 430
      DefaultDrawing = False
      FixedCols = 0
      FixedRows = 1
      Options = [goVertLine, goHorzLine]
      ScrollBars = ssVertical
      BorderStyle = bsNone
      Color = 16316404
      ColCount = 4
      RowCount = 21
      DefaultRowHeight = 28
      TabOrder = 0
      OnDrawCell = gridReviewDrawCell
    end
    object btnAgain: TButton
      Left = 24
      Top = 550
      Width = 180
      Height = 40
      Caption = #1055#1088#1086#1081#1090#1080' '#1077#1097#1105' '#1088#1072#1079
      TabOrder = 1
      OnClick = btnAgainClick
    end
    object btnClose: TButton
      Left = 776
      Top = 550
      Width = 120
      Height = 40
      Caption = #1047#1072#1082#1088#1099#1090#1100
      ModalResult = 2
      TabOrder = 2
    end
  end
end
