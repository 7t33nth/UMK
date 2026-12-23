object TasksForm: TTasksForm
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1047#1072#1076#1072#1085#1080#1103
  ClientHeight = 610
  ClientWidth = 960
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
  object pcTasks: TPageControl
    Left = 8
    Top = 8
    Width = 944
    Height = 520
    ActivePage = tsTask1
    TabOrder = 0
    OnChange = pcTasksChange
    object tsTask1: TTabSheet
      Caption = #167'1. '#1043#1076#1077' '#1079#1076#1077#1089#1100' '#1048#1048'?'
      object lblTask1: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1054#1090#1084#1077#1090#1100#1090#1077' '#1089#1080#1089#1090#1077#1084#1099', '#1074' '#1082#1086#1090#1086#1088#1099#1093' '#1080#1089#1087#1086#1083#1100#1079#1091#1077#1090#1089#1103' '#1080#1089#1082#1091#1089#1089#1090#1074#1077#1085#1085#1099#1081' '#1080#1085#1090#1077#1083 +
          #1083#1077#1082#1090'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object gbAI: TGroupBox
        Left = 20
        Top = 64
        Width = 896
        Height = 356
        Caption = ' '#1057#1080#1089#1090#1077#1084#1099' '
        TabOrder = 0
        object cbAI1: TCheckBox
          Left = 24
          Top = 30
          Width = 820
          Height = 26
          Caption = #1043#1086#1083#1086#1089#1086#1074#1086#1081' '#1087#1086#1084#1086#1097#1085#1080#1082', '#1082#1086#1090#1086#1088#1099#1081' '#1087#1086#1085#1080#1084#1072#1077#1090' '#1088#1077#1095#1100
          Tag = 1
          TabOrder = 0
        end
        object cbAI2: TCheckBox
          Left = 24
          Top = 70
          Width = 820
          Height = 26
          Caption = #1050#1072#1083#1100#1082#1091#1083#1103#1090#1086#1088
          Tag = 0
          TabOrder = 1
        end
        object cbAI3: TCheckBox
          Left = 24
          Top = 110
          Width = 820
          Height = 26
          Caption = #1060#1080#1083#1100#1090#1088' '#1089#1087#1072#1084#1072', '#1082#1086#1090#1086#1088#1099#1081' '#1091#1095#1080#1090#1089#1103' '#1085#1072' '#1087#1080#1089#1100#1084#1072#1093
          Tag = 1
          TabOrder = 2
        end
        object cbAI4: TCheckBox
          Left = 24
          Top = 150
          Width = 820
          Height = 26
          Caption = #1057#1074#1077#1090#1086#1092#1086#1088', '#1082#1086#1090#1086#1088#1099#1081' '#1087#1077#1088#1077#1082#1083#1102#1095#1072#1077#1090#1089#1103' '#1087#1086' '#1090#1072#1081#1084#1077#1088#1091
          Tag = 0
          TabOrder = 3
        end
        object cbAI5: TCheckBox
          Left = 24
          Top = 190
          Width = 820
          Height = 26
          Caption = #1056#1072#1089#1087#1086#1079#1085#1072#1074#1072#1085#1080#1077' '#1083#1080#1094' '#1085#1072' '#1092#1086#1090#1086#1075#1088#1072#1092#1080#1103#1093
          Tag = 1
          TabOrder = 4
        end
        object cbAI6: TCheckBox
          Left = 24
          Top = 230
          Width = 820
          Height = 26
          Caption = #1060#1091#1085#1082#1094#1080#1103' '#1057#1059#1052#1052' '#1074' '#1101#1083#1077#1082#1090#1088#1086#1085#1085#1086#1081' '#1090#1072#1073#1083#1080#1094#1077
          Tag = 0
          TabOrder = 5
        end
        object cbAI7: TCheckBox
          Left = 24
          Top = 270
          Width = 820
          Height = 26
          Caption = #1055#1086#1076#1073#1086#1088' '#1092#1080#1083#1100#1084#1086#1074' '#1087#1086' '#1074#1072#1096#1080#1084' '#1087#1088#1086#1096#1083#1099#1084' '#1087#1088#1086#1089#1084#1086#1090#1088#1072#1084
          Tag = 1
          TabOrder = 6
        end
        object cbAI8: TCheckBox
          Left = 24
          Top = 310
          Width = 820
          Height = 26
          Caption = #1041#1091#1076#1080#1083#1100#1085#1080#1082
          Tag = 0
          TabOrder = 7
        end
      end
    end
    object tsTask2: TTabSheet
      Caption = #167'1. '#1061#1088#1086#1085#1086#1083#1086#1075#1080#1103
      object lblTask2: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1042#1087#1080#1096#1080#1090#1077' '#1074' '#1090#1072#1073#1083#1080#1094#1091' '#1075#1086#1076' '#1082#1072#1078#1076#1086#1075#1086' '#1089#1086#1073#1099#1090#1080#1103'. '#1065#1105#1083#1082#1085#1080#1090#1077' '#1087#1086' '#1103#1095#1077#1081#1082#1077' '#1074' ' +
          #1089#1090#1086#1083#1073#1094#1077' '#171#1043#1086#1076#187' '#1080' '#1074#1074#1077#1076#1080#1090#1077' '#1095#1080#1089#1083#1086'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object gridYears: TStringGrid
        Left = 20
        Top = 72
        Width = 722
        Height = 223
        DefaultDrawing = False
        FixedCols = 0
        FixedRows = 1
        Options = [goVertLine, goHorzLine, goEditing]
        ScrollBars = ssNone
        BorderStyle = bsNone
        Color = 16316404
        ColCount = 2
        RowCount = 6
        DefaultRowHeight = 36
        TabOrder = 0
        OnDrawCell = GridDrawCell
        OnSelectCell = gridYearsSelectCell
        OnSetEditText = GridSetEditText
      end
    end
    object tsTask3: TTabSheet
      Caption = #167'2. '#1057#1092#1077#1088#1099
      object lblTask3: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1044#1083#1103' '#1082#1072#1078#1076#1086#1075#1086' '#1087#1088#1080#1084#1077#1088#1072' '#1074#1087#1080#1096#1080#1090#1077' '#1085#1086#1084#1077#1088' '#1089#1092#1077#1088#1099', '#1074' '#1082#1086#1090#1086#1088#1086#1081' '#1087#1088#1080#1084#1077#1085#1103#1077#1090 +
          #1089#1103' '#1090#1072#1082#1072#1103' '#1089#1080#1089#1090#1077#1084#1072'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object gridSpheres: TStringGrid
        Left = 20
        Top = 72
        Width = 642
        Height = 260
        DefaultDrawing = False
        FixedCols = 0
        FixedRows = 1
        Options = [goVertLine, goHorzLine, goEditing]
        ScrollBars = ssNone
        BorderStyle = bsNone
        Color = 16316404
        ColCount = 2
        RowCount = 7
        DefaultRowHeight = 36
        TabOrder = 0
        OnDrawCell = GridDrawCell
        OnSelectCell = gridYearsSelectCell
        OnSetEditText = GridSetEditText
      end
      object gbSpheres: TGroupBox
        Left = 682
        Top = 66
        Width = 234
        Height = 266
        Caption = ' '#1057#1092#1077#1088#1099' '
        TabOrder = 1
        object lblSpheres: TLabel
          Left = 20
          Top = 30
          Width = 200
          Height = 190
          AutoSize = False
          Caption = 
            '1. '#1052#1077#1076#1080#1094#1080#1085#1072#13'2. '#1058#1088#1072#1085#1089#1087#1086#1088#1090#13'3. '#1060#1080#1085#1072#1085#1089#1099#13'4. '#1055#1088#1086#1084#1099#1096#1083#1077#1085#1085#1086#1089#1090#1100#13'5. '#1054#1073#1088 +
            #1072#1079#1086#1074#1072#1085#1080#1077#13'6. '#1057#1077#1083#1100#1089#1082#1086#1077' '#1093#1086#1079#1103#1081#1089#1090#1074#1086
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 3878930
          Font.Height = -15
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          Transparent = True
          WordWrap = True
        end
      end
    end
    object tsTask4: TTabSheet
      Caption = #167'3. '#1042#1080#1076#1099' '#1086#1073#1091#1095#1077#1085#1080#1103
      object lblTask4: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = #1054#1087#1088#1077#1076#1077#1083#1080#1090#1077' '#1074#1080#1076' '#1084#1072#1096#1080#1085#1085#1086#1075#1086' '#1086#1073#1091#1095#1077#1085#1080#1103' '#1074' '#1082#1072#1078#1076#1086#1081' '#1089#1080#1090#1091#1072#1094#1080#1080'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object rgKind1: TRadioGroup
        Left = 20
        Top = 56
        Width = 896
        Height = 84
        Caption = 
          ' 1. '#1055#1088#1086#1075#1088#1072#1084#1084#1072' '#1091#1095#1080#1090#1089#1103' '#1086#1087#1088#1077#1076#1077#1083#1103#1090#1100' '#1087#1086#1088#1086#1076#1091' '#1089#1086#1073#1072#1082#1080' '#1087#1086' '#1092#1086#1090#1086#1075#1088#1072#1092#1080#1103#1084 +
          ' '#1089' '#1087#1086#1076#1087#1080#1089#1103#1084#1080' '
        Columns = 3
        Items.Strings = (
          #1057' '#1091#1095#1080#1090#1077#1083#1077#1084
          #1041#1077#1079' '#1091#1095#1080#1090#1077#1083#1103
          #1057' '#1087#1086#1076#1082#1088#1077#1087#1083#1077#1085#1080#1077#1084)
        TabOrder = 0
        Tag = 0
      end
      object rgKind2: TRadioGroup
        Left = 20
        Top = 154
        Width = 896
        Height = 84
        Caption = 
          ' 2. '#1052#1072#1075#1072#1079#1080#1085' '#1076#1077#1083#1080#1090' '#1087#1086#1082#1091#1087#1072#1090#1077#1083#1077#1081' '#1085#1072' '#1075#1088#1091#1087#1087#1099' '#1089#1086' '#1089#1093#1086#1078#1080#1084#1080' '#1087#1086#1082#1091#1087#1082#1072#1084#1080 +
          ', '#1075#1088#1091#1087#1087#1099' '#1079#1072#1088#1072#1085#1077#1077' '#1085#1077' '#1079#1072#1076#1072#1085#1099' '
        Columns = 3
        Items.Strings = (
          #1057' '#1091#1095#1080#1090#1077#1083#1077#1084
          #1041#1077#1079' '#1091#1095#1080#1090#1077#1083#1103
          #1057' '#1087#1086#1076#1082#1088#1077#1087#1083#1077#1085#1080#1077#1084)
        TabOrder = 1
        Tag = 1
      end
      object rgKind3: TRadioGroup
        Left = 20
        Top = 252
        Width = 896
        Height = 84
        Caption = 
          ' 3. '#1056#1086#1073#1086#1090' '#1091#1095#1080#1090#1089#1103' '#1093#1086#1076#1080#1090#1100': '#1079#1072' '#1091#1076#1072#1095#1085#1099#1081' '#1096#1072#1075' '#1087#1086#1083#1091#1095#1072#1077#1090' '#1085#1072#1075#1088#1072#1076#1091', '#1079#1072 +
          ' '#1087#1072#1076#1077#1085#1080#1077' '#1096#1090#1088#1072#1092' '
        Columns = 3
        Items.Strings = (
          #1057' '#1091#1095#1080#1090#1077#1083#1077#1084
          #1041#1077#1079' '#1091#1095#1080#1090#1077#1083#1103
          #1057' '#1087#1086#1076#1082#1088#1077#1087#1083#1077#1085#1080#1077#1084)
        TabOrder = 2
        Tag = 2
      end
      object rgKind4: TRadioGroup
        Left = 20
        Top = 350
        Width = 896
        Height = 84
        Caption = 
          ' 4. '#1052#1086#1076#1077#1083#1100' '#1087#1088#1077#1076#1089#1082#1072#1079#1099#1074#1072#1077#1090' '#1094#1077#1085#1091' '#1082#1074#1072#1088#1090#1080#1088#1099' '#1087#1086' '#1090#1072#1073#1083#1080#1094#1077' '#1087#1088#1086#1096#1083#1099#1093' '#1087#1088 +
          #1086#1076#1072#1078' '#1089' '#1094#1077#1085#1072#1084#1080' '
        Columns = 3
        Items.Strings = (
          #1057' '#1091#1095#1080#1090#1077#1083#1077#1084
          #1041#1077#1079' '#1091#1095#1080#1090#1077#1083#1103
          #1057' '#1087#1086#1076#1082#1088#1077#1087#1083#1077#1085#1080#1077#1084)
        TabOrder = 3
        Tag = 0
      end
    end
    object tsTask5: TTabSheet
      Caption = #167'3. '#1056#1072#1089#1095#1105#1090#1099
      object lblTask5: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1044#1083#1103' '#1086#1073#1091#1095#1077#1085#1080#1103' '#1084#1086#1076#1077#1083#1080' '#1089#1086#1073#1088#1072#1083#1080' 2500 '#1092#1086#1090#1086#1075#1088#1072#1092#1080#1081'. 80% '#1086#1090#1076#1072#1083#1080' '#1074' '#1086#1073 +
          #1091#1095#1072#1102#1097#1091#1102' '#1074#1099#1073#1086#1088#1082#1091', '#1086#1089#1090#1072#1083#1100#1085#1099#1077' '#1074' '#1090#1077#1089#1090#1086#1074#1091#1102'. '#1053#1072' '#1090#1077#1089#1090#1086#1074#1086#1081' '#1074#1099#1073#1086#1088#1082#1077' '#1084 +
          #1086#1076#1077#1083#1100' '#1076#1072#1083#1072' 460 '#1074#1077#1088#1085#1099#1093' '#1086#1090#1074#1077#1090#1086#1074'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object lblCalc1: TLabel
        Left = 20
        Top = 90
        Width = 430
        Height = 24
        AutoSize = False
        Caption = #1057#1082#1086#1083#1100#1082#1086' '#1092#1086#1090#1086#1075#1088#1072#1092#1080#1081' '#1074' '#1086#1073#1091#1095#1072#1102#1097#1077#1081' '#1074#1099#1073#1086#1088#1082#1077'?'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object edTrain: TEdit
        Left = 470
        Top = 86
        Width = 120
        Height = 28
        MaxLength = 6
        TabOrder = 0
      end
      object lblCalc2: TLabel
        Left = 20
        Top = 136
        Width = 430
        Height = 24
        AutoSize = False
        Caption = #1057#1082#1086#1083#1100#1082#1086' '#1092#1086#1090#1086#1075#1088#1072#1092#1080#1081' '#1074' '#1090#1077#1089#1090#1086#1074#1086#1081' '#1074#1099#1073#1086#1088#1082#1077'?'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object edTest: TEdit
        Left = 470
        Top = 132
        Width = 120
        Height = 28
        MaxLength = 6
        TabOrder = 1
      end
      object lblCalc3: TLabel
        Left = 20
        Top = 182
        Width = 430
        Height = 24
        AutoSize = False
        Caption = #1050#1072#1082#1086#1074#1072' '#1090#1086#1095#1085#1086#1089#1090#1100' '#1084#1086#1076#1077#1083#1080' '#1074' '#1087#1088#1086#1094#1077#1085#1090#1072#1093'?'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object edAccuracy: TEdit
        Left = 470
        Top = 178
        Width = 120
        Height = 28
        MaxLength = 6
        TabOrder = 2
      end
      object lblCalc4: TLabel
        Left = 20
        Top = 240
        Width = 700
        Height = 24
        AutoSize = False
        Caption = 
          #1055#1086#1076#1089#1082#1072#1079#1082#1072': '#1090#1086#1095#1085#1086#1089#1090#1100' = '#1074#1077#1088#1085#1099#1077' '#1086#1090#1074#1077#1090#1099' / '#1088#1072#1079#1084#1077#1088' '#1090#1077#1089#1090#1086#1074#1086#1081' '#1074#1099#1073#1086#1088#1082 +
          #1080' * 100%'
        Transparent = True
        WordWrap = True
      end
    end
    object tsTask6: TTabSheet
      Caption = #167'4. '#1053#1077#1081#1088#1086#1085
      object lblTask6: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1055#1086#1076#1073#1077#1088#1080#1090#1077' '#1074#1077#1089#1072' '#1080' '#1087#1086#1088#1086#1075' '#1090#1072#1082', '#1095#1090#1086#1073#1099' '#1089#1090#1086#1083#1073#1077#1094' y '#1089#1086#1074#1087#1072#1083' '#1089#1086' '#1089#1090#1086#1083#1073#1094 +
          #1086#1084' '#171#1053#1091#1078#1085#1086#187'. '#1056#1077#1096#1080#1090#1077' '#1079#1072#1076#1072#1095#1091' '#1076#1083#1103' '#1082#1072#1078#1076#1086#1081' '#1080#1079' '#1090#1088#1105#1093' '#1086#1087#1077#1088#1072#1094#1080#1081' '#1080' '#1082#1072#1078#1076 +
          #1099#1081' '#1088#1072#1079' '#1085#1072#1078#1080#1084#1072#1081#1090#1077' '#171#1055#1088#1086#1074#1077#1088#1080#1090#1100#187'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object rgGoal: TRadioGroup
        Left = 20
        Top = 66
        Width = 440
        Height = 62
        Caption = ' '#1050#1072#1082#1091#1102' '#1086#1087#1077#1088#1072#1094#1080#1102' '#1076#1086#1083#1078#1077#1085' '#1074#1099#1087#1086#1083#1085#1103#1090#1100' '#1085#1077#1081#1088#1086#1085' '
        Columns = 3
        ItemIndex = 0
        Items.Strings = (
          'x1 '#1048' x2'
          'x1 '#1048#1051#1048' x2'
          'x1, '#1085#1086' '#1085#1077' x2')
        TabOrder = 0
        OnClick = NeuronChange
      end
      object lblW1: TLabel
        Left = 20
        Top = 148
        Width = 120
        Height = 22
        AutoSize = False
        Caption = ''
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
      end
      object sbW1: TScrollBar
        Left = 140
        Top = 150
        Width = 320
        Height = 18
        Min = -5
        Max = 5
        LargeChange = 1
        PageSize = 0
        TabOrder = 1
        OnChange = NeuronChange
      end
      object lblW2: TLabel
        Left = 20
        Top = 200
        Width = 120
        Height = 22
        AutoSize = False
        Caption = ''
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
      end
      object sbW2: TScrollBar
        Left = 140
        Top = 202
        Width = 320
        Height = 18
        Min = -5
        Max = 5
        LargeChange = 1
        PageSize = 0
        TabOrder = 2
        OnChange = NeuronChange
      end
      object lblW3: TLabel
        Left = 20
        Top = 252
        Width = 120
        Height = 22
        AutoSize = False
        Caption = ''
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
      end
      object sbW3: TScrollBar
        Left = 140
        Top = 254
        Width = 320
        Height = 18
        Min = -5
        Max = 5
        LargeChange = 1
        PageSize = 0
        TabOrder = 3
        OnChange = NeuronChange
      end
      object gridNeuron: TStringGrid
        Left = 20
        Top = 312
        Width = 440
        Height = 146
        DefaultDrawing = False
        FixedCols = 0
        FixedRows = 0
        Options = [goVertLine, goHorzLine]
        ScrollBars = ssNone
        BorderStyle = bsNone
        Color = 16316404
        ColCount = 5
        RowCount = 5
        DefaultRowHeight = 28
        DefaultColWidth = 87
        TabOrder = 4
        OnDrawCell = GridDrawCell
      end
      object pbNeuron: TPaintBox
        Left = 488
        Top = 112
        Width = 428
        Height = 346
        OnPaint = pbNeuronPaint
      end
      object cbX1: TCheckBox
        Left = 500
        Top = 78
        Width = 120
        Height = 21
        Caption = #1042#1093#1086#1076' x1'
        TabOrder = 5
        OnClick = NeuronChange
      end
      object cbX2: TCheckBox
        Left = 640
        Top = 78
        Width = 120
        Height = 21
        Caption = #1042#1093#1086#1076' x2'
        TabOrder = 6
        OnClick = NeuronChange
      end
    end
    object tsTask7: TTabSheet
      Caption = #167'5. '#1064#1072#1075#1080' '#1086#1073#1091#1095#1077#1085#1080#1103
      object lblTask7: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1056#1072#1089#1089#1090#1072#1074#1100#1090#1077' '#1101#1090#1072#1087#1099' '#1086#1073#1091#1095#1077#1085#1080#1103' '#1085#1077#1081#1088#1086#1085#1085#1086#1081' '#1089#1077#1090#1080' '#1074' '#1087#1088#1072#1074#1080#1083#1100#1085#1086#1084' '#1087#1086#1088#1103#1076#1082 +
          #1077'. '#1042#1099#1076#1077#1083#1080#1090#1077' '#1089#1090#1088#1086#1082#1091' '#1080' '#1076#1074#1080#1075#1072#1081#1090#1077' '#1077#1105' '#1082#1085#1086#1087#1082#1072#1084#1080'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object lbSteps: TListBox
        Left = 20
        Top = 72
        Width = 560
        Height = 252
        ItemHeight = 40
        Style = lbOwnerDrawFixed
        TabOrder = 0
        OnDrawItem = lbStepsDrawItem
      end
      object btnUp: TButton
        Left = 596
        Top = 72
        Width = 140
        Height = 38
        Caption = #1042#1099#1096#1077
        TabOrder = 1
        OnClick = btnUpClick
      end
      object btnDown: TButton
        Left = 596
        Top = 118
        Width = 140
        Height = 38
        Caption = #1053#1080#1078#1077
        TabOrder = 2
        OnClick = btnDownClick
      end
    end
    object tsTask8: TTabSheet
      Caption = #167'6. '#1058#1072#1073#1083#1080#1094#1072
      object lblTask8: TLabel
        Left = 20
        Top = 16
        Width = 896
        Height = 46
        AutoSize = False
        Caption = 
          #1053#1077#1081#1088#1086#1085' '#1091#1095#1080#1090#1089#1103' '#1086#1087#1077#1088#1072#1094#1080#1080' '#1048#1051#1048'. '#1057#1077#1081#1095#1072#1089' w1 = 1, w2 = 1, Q = 2. '#1047#1072 +
          #1087#1086#1083#1085#1080#1090#1077' '#1087#1091#1089#1090#1099#1077' '#1089#1090#1086#1083#1073#1094#1099': '#1089#1091#1084#1084#1072' S, '#1086#1090#1074#1077#1090' '#1085#1077#1081#1088#1086#1085#1072' (1, '#1077#1089#1083#1080' S '#1085#1077 +
          ' '#1084#1077#1085#1100#1096#1077' Q), '#1086#1096#1080#1073#1082#1072' = '#1074#1077#1088#1085#1099#1081' '#1086#1090#1074#1077#1090' '#1084#1080#1085#1091#1089' '#1086#1090#1074#1077#1090' '#1085#1077#1081#1088#1086#1085#1072'.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 3878930
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
      end
      object gridSheet: TStringGrid
        Left = 20
        Top = 76
        Width = 722
        Height = 186
        DefaultDrawing = False
        FixedCols = 0
        FixedRows = 1
        Options = [goVertLine, goHorzLine, goEditing]
        ScrollBars = ssNone
        BorderStyle = bsNone
        Color = 16316404
        ColCount = 6
        RowCount = 5
        DefaultRowHeight = 36
        DefaultColWidth = 119
        TabOrder = 0
        OnDrawCell = GridDrawCell
        OnSelectCell = gridSheetSelectCell
        OnSetEditText = GridSetEditText
      end
      object gbRule: TGroupBox
        Left = 20
        Top = 280
        Width = 722
        Height = 126
        Caption = 
          ' '#1063#1090#1086' '#1087#1088#1072#1074#1080#1083#1086' '#1087#1077#1088#1094#1077#1087#1090#1088#1086#1085#1072' '#1076#1077#1083#1072#1077#1090' '#1089' '#1087#1086#1088#1086#1075#1086#1084', '#1077#1089#1083#1080' '#1086#1096#1080#1073#1082#1072' '#1088#1072#1074#1085#1072 +
          ' 1? '
        TabOrder = 1
        object rbRule1: TRadioButton
          Left = 20
          Top = 28
          Width = 640
          Height = 24
          Caption = #1059#1074#1077#1083#1080#1095#1080#1090#1100' '#1087#1086#1088#1086#1075' Q'
          TabOrder = 0
        end
        object rbRule2: TRadioButton
          Left = 20
          Top = 58
          Width = 640
          Height = 24
          Caption = #1059#1084#1077#1085#1100#1096#1080#1090#1100' '#1087#1086#1088#1086#1075' Q'
          TabOrder = 1
        end
        object rbRule3: TRadioButton
          Left = 20
          Top = 88
          Width = 640
          Height = 24
          Caption = #1054#1089#1090#1072#1074#1080#1090#1100' '#1087#1086#1088#1086#1075' '#1073#1077#1079' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
          TabOrder = 2
        end
      end
    end
  end
  object btnCheck: TButton
    Left = 16
    Top = 548
    Width = 160
    Height = 40
    Caption = #1055#1088#1086#1074#1077#1088#1080#1090#1100
    TabOrder = 1
    OnClick = btnCheckClick
  end
  object btnReset: TButton
    Left = 186
    Top = 548
    Width = 140
    Height = 40
    Caption = #1053#1072#1095#1072#1090#1100' '#1079#1072#1085#1086#1074#1086
    TabOrder = 2
    OnClick = btnResetClick
  end
  object lblResult: TLabel
    Left = 346
    Top = 548
    Width = 460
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
    Left = 824
    Top = 548
    Width = 120
    Height = 40
    Caption = #1047#1072#1082#1088#1099#1090#1100
    Cancel = True
    ModalResult = 2
    TabOrder = 3
  end
end
