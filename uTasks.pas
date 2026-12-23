unit uTasks;

{ Задания к параграфам. Каждое задание - отдельная вкладка,
  кнопка «Проверить» проверяет открытую вкладку. }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Grids;

type
  TTasksForm = class(TForm)
    pcTasks: TPageControl;
    tsTask1: TTabSheet;
    lblTask1: TLabel;
    gbAI: TGroupBox;
    cbAI1: TCheckBox;
    cbAI2: TCheckBox;
    cbAI3: TCheckBox;
    cbAI4: TCheckBox;
    cbAI5: TCheckBox;
    cbAI6: TCheckBox;
    cbAI7: TCheckBox;
    cbAI8: TCheckBox;
    tsTask2: TTabSheet;
    lblTask2: TLabel;
    gridYears: TStringGrid;
    tsTask3: TTabSheet;
    lblTask3: TLabel;
    gridSpheres: TStringGrid;
    gbSpheres: TGroupBox;
    lblSpheres: TLabel;
    tsTask4: TTabSheet;
    lblTask4: TLabel;
    rgKind1: TRadioGroup;
    rgKind2: TRadioGroup;
    rgKind3: TRadioGroup;
    rgKind4: TRadioGroup;
    tsTask5: TTabSheet;
    lblTask5: TLabel;
    lblCalc1: TLabel;
    edTrain: TEdit;
    lblCalc2: TLabel;
    edTest: TEdit;
    lblCalc3: TLabel;
    edAccuracy: TEdit;
    lblCalc4: TLabel;
    tsTask6: TTabSheet;
    lblTask6: TLabel;
    rgGoal: TRadioGroup;
    lblW1: TLabel;
    sbW1: TScrollBar;
    lblW2: TLabel;
    sbW2: TScrollBar;
    lblW3: TLabel;
    sbW3: TScrollBar;
    gridNeuron: TStringGrid;
    pbNeuron: TPaintBox;
    cbX1: TCheckBox;
    cbX2: TCheckBox;
    tsTask7: TTabSheet;
    lblTask7: TLabel;
    lbSteps: TListBox;
    btnUp: TButton;
    btnDown: TButton;
    tsTask8: TTabSheet;
    lblTask8: TLabel;
    gridSheet: TStringGrid;
    gbRule: TGroupBox;
    rbRule1: TRadioButton;
    rbRule2: TRadioButton;
    rbRule3: TRadioButton;
    btnCheck: TButton;
    btnReset: TButton;
    lblResult: TLabel;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure pcTasksChange(Sender: TObject);
    procedure btnCheckClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure GridDrawCell(Sender: TObject; ACol, ARow: Integer;
      ARect: TRect; State: TGridDrawState);
    procedure GridSetEditText(Sender: TObject; ACol, ARow: Integer;
      const Value: string);
    procedure gridYearsSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure gridSheetSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure NeuronChange(Sender: TObject);
    procedure pbNeuronPaint(Sender: TObject);
    procedure lbStepsDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure btnUpClick(Sender: TObject);
    procedure btnDownClick(Sender: TObject);
  private
    FRight, FTotal: Integer;                 // верно / всего в проверке
    FGoalDone: array[0..2] of Boolean;       // освоенные нейроном операции
    procedure Count(IsRight: Boolean);
    procedure CheckCell(Grid: TStringGrid; ACol, ARow, Answer: Integer);
    procedure CheckEdit(Edit: TEdit; Answer: Integer);
    procedure ClearGrid(Grid: TStringGrid; FirstCol: Integer);
    procedure MixSteps;
    procedure MoveStep(Delta: Integer);
    procedure FillGrids;
    function Goal(X1, X2: Integer): Integer;
    function NeuronSum(X1, X2: Integer): Integer;
    function NeuronOut(X1, X2: Integer): Integer;
  public
    procedure OpenTask(Number: Integer);
  end;

var
  TasksForm: TTasksForm;

implementation

uses uData;

{$R *.dfm}

const
  EVENTS: array[1..5] of string = (
    'Алан Тьюринг предложил тест для проверки разумности машин',
    'Дартмутская конференция закрепила термин «искусственный интеллект»',
    'Deep Blue выиграл матч у Гарри Каспарова',
    'AlexNet победила в конкурсе распознавания изображений',
    'AlphaGo победила Ли Седоля в игре го');
  YEARS: array[1..5] of Integer = (1950, 1956, 1997, 2012, 2016);

  EXAMPLES: array[1..6] of string = (
    'Поиск брака по фотографии детали',
    'Подбор упражнений по уровню ученика',
    'Выделение подозрительных участков на снимке',
    'Распознавание разметки и пешеходов',
    'Поиск подозрительных операций по карте',
    'Оценка состояния посевов по снимкам с дрона');
  SPHERES: array[1..6] of Integer = (4, 5, 1, 2, 3, 6);

  // Верный порядок шагов обучения (задание 7)
  STEPS: array[0..5] of string = (
    'Задать случайные веса',
    'Подать на вход пример из обучающей выборки',
    'Вычислить ответ сети',
    'Сравнить ответ с правильным и найти ошибку',
    'Изменить веса, чтобы уменьшить ошибку',
    'Проверить сеть на тестовой выборке');
  // В каком порядке шаги показаны ученику сначала
  MIXED: array[0..5] of Integer = (2, 5, 0, 4, 1, 3);

procedure TTasksForm.FormCreate(Sender: TObject);
begin
  pbNeuron.Font.Size := 11;
  tsTask6.DoubleBuffered := True;
  lbSteps.ItemHeight := Dpi(40);
  FillGrids;
  MixSteps;
  NeuronChange(nil);
end;

procedure TTasksForm.FillGrids;
const
  SHEET: array[0..5] of string = ('x1', 'x2', 'Верный ответ', 'Сумма S',
    'Ответ нейрона', 'Ошибка');
var
  i: Integer;
begin
  gridYears.ColWidths[0] := Dpi(600);
  gridYears.ColWidths[1] := Dpi(120);
  gridYears.Cells[0, 0] := 'Событие';
  gridYears.Cells[1, 0] := 'Год';
  for i := 1 to 5 do
    gridYears.Cells[0, i] := EVENTS[i];

  gridSpheres.ColWidths[0] := Dpi(520);
  gridSpheres.ColWidths[1] := Dpi(120);
  gridSpheres.Cells[0, 0] := 'Что делает система';
  gridSpheres.Cells[1, 0] := 'Сфера, №';
  for i := 1 to 6 do
    gridSpheres.Cells[0, i] := EXAMPLES[i];

  for i := 0 to 5 do
    gridSheet.Cells[i, 0] := SHEET[i];
  for i := 0 to 3 do
  begin
    gridSheet.Cells[0, i + 1] := IntToStr(i div 2);
    gridSheet.Cells[1, i + 1] := IntToStr(i mod 2);
    gridSheet.Cells[2, i + 1] := IntToStr(Ord(i > 0));
  end;
  gridYears.Col := 1;
  gridSpheres.Col := 1;
  gridSheet.Col := 3;
end;

procedure TTasksForm.OpenTask(Number: Integer);
begin
  pcTasks.ActivePageIndex := Number - 1;
  pcTasksChange(nil);
  ShowModal;
end;

procedure TTasksForm.pcTasksChange(Sender: TObject);
begin
  if TaskDone[pcTasks.ActivePageIndex + 1] then
  begin
    lblResult.Font.Color := clOk;
    lblResult.Caption := 'Задание решено';
  end
  else
    lblResult.Caption := '';
end;

{ ---------- Проверка ---------- }

procedure TTasksForm.Count(IsRight: Boolean);
begin
  Inc(FTotal);
  if IsRight then Inc(FRight);
end;

procedure TTasksForm.CheckCell(Grid: TStringGrid; ACol, ARow,
  Answer: Integer);
begin
  if Trim(Grid.Cells[ACol, ARow]) = IntToStr(Answer) then
    Grid.Objects[ACol, ARow] := TObject(CELL_OK)
  else
    Grid.Objects[ACol, ARow] := TObject(CELL_BAD);
  Count(Grid.Objects[ACol, ARow] = TObject(CELL_OK));
end;

procedure TTasksForm.CheckEdit(Edit: TEdit; Answer: Integer);
begin
  if Trim(Edit.Text) = IntToStr(Answer) then
    Edit.Color := clOkBg
  else
    Edit.Color := clBadBg;
  Count(Edit.Color = clOkBg);
end;

procedure TTasksForm.btnCheckClick(Sender: TObject);
var
  i, X1, X2, Same: Integer;
  Box: TCheckBox;
  Group: TRadioGroup;
begin
  FRight := 0;
  FTotal := 0;
  case pcTasks.ActivePageIndex + 1 of
    1: for i := 0 to gbAI.ControlCount - 1 do
       begin
         Box := gbAI.Controls[i] as TCheckBox;
         Count(Box.Checked = (Box.Tag = 1));   // Tag = 1 у систем с ИИ
       end;
    2: for i := 1 to 5 do
         CheckCell(gridYears, 1, i, YEARS[i]);
    3: for i := 1 to 6 do
         CheckCell(gridSpheres, 1, i, SPHERES[i]);
    4: for i := 1 to 4 do
       begin
         Group := FindComponent('rgKind' + IntToStr(i)) as TRadioGroup;
         Count(Group.ItemIndex = Group.Tag);   // в Tag номер верного вида
       end;
    5: begin
         CheckEdit(edTrain, 2000);
         CheckEdit(edTest, 500);
         CheckEdit(edAccuracy, 92);
       end;
    6: begin
         Same := 0;
         for X1 := 0 to 1 do
           for X2 := 0 to 1 do
             if NeuronOut(X1, X2) = Goal(X1, X2) then Inc(Same);
         if Same = 4 then FGoalDone[rgGoal.ItemIndex] := True;
         for i := 0 to 2 do
           Count(FGoalDone[i]);
       end;
    7: for i := 0 to 5 do
         Count(lbSteps.Items[i] = STEPS[i]);
    8: begin
         for i := 0 to 3 do
         begin
           X1 := i div 2;
           X2 := i mod 2;
           CheckCell(gridSheet, 3, i + 1, X1 + X2);
           CheckCell(gridSheet, 4, i + 1, Ord(X1 + X2 >= 2));
           CheckCell(gridSheet, 5, i + 1, Ord(i > 0) - Ord(X1 + X2 >= 2));
         end;
         Count(rbRule2.Checked);
       end;
  end;

  if FRight = FTotal then
  begin
    TaskDone[pcTasks.ActivePageIndex + 1] := True;
    lblResult.Font.Color := clOk;
    lblResult.Caption := 'Всё верно, задание решено!';
  end
  else
  begin
    lblResult.Font.Color := clBad;
    if pcTasks.ActivePageIndex = 5 then
      lblResult.Caption := Format('Нейрон освоил операций: %d из 3', [FRight])
    else
      lblResult.Caption := Format('Верно %d из %d. Исправьте и проверьте снова',
        [FRight, FTotal]);
  end;
end;

procedure TTasksForm.ClearGrid(Grid: TStringGrid; FirstCol: Integer);
var
  C, R: Integer;
begin
  for R := 1 to Grid.RowCount - 1 do
    for C := FirstCol to Grid.ColCount - 1 do
    begin
      Grid.Cells[C, R] := '';
      Grid.Objects[C, R] := nil;
    end;
end;

procedure TTasksForm.btnResetClick(Sender: TObject);
var
  i: Integer;
begin
  case pcTasks.ActivePageIndex + 1 of
    1: for i := 0 to gbAI.ControlCount - 1 do
         (gbAI.Controls[i] as TCheckBox).Checked := False;
    2: ClearGrid(gridYears, 1);
    3: ClearGrid(gridSpheres, 1);
    4: for i := 1 to 4 do
         (FindComponent('rgKind' + IntToStr(i)) as TRadioGroup).ItemIndex := -1;
    5: begin
         edTrain.Text := '';
         edTest.Text := '';
         edAccuracy.Text := '';
         edTrain.Color := clWindow;
         edTest.Color := clWindow;
         edAccuracy.Color := clWindow;
       end;
    6: begin
         for i := 0 to 2 do
           FGoalDone[i] := False;
         sbW1.Position := 0;
         sbW2.Position := 0;
         sbW3.Position := 0;
       end;
    7: MixSteps;
    8: begin
         ClearGrid(gridSheet, 3);
         rbRule1.Checked := False;
         rbRule2.Checked := False;
         rbRule3.Checked := False;
       end;
  end;
  TaskDone[pcTasks.ActivePageIndex + 1] := False;
  lblResult.Caption := '';
end;

{ ---------- Таблицы ---------- }

procedure TTasksForm.GridDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
var
  Grid: TStringGrid;
begin
  Grid := Sender as TStringGrid;
  DrawTableCell(Grid, ACol, ARow, ARect, Integer(Grid.Objects[ACol, ARow]));
end;

{ После правки пометка «верно / неверно» снимается }
procedure TTasksForm.GridSetEditText(Sender: TObject; ACol, ARow: Integer;
  const Value: string);
begin
  (Sender as TStringGrid).Objects[ACol, ARow] := nil;
end;

{ Менять можно только столбцы для ответов }
procedure TTasksForm.gridYearsSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  CanSelect := (ACol = 1) and (ARow > 0);
end;

procedure TTasksForm.gridSheetSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  CanSelect := (ACol >= 3) and (ARow > 0);
end;

{ ---------- Задание 6: модель нейрона ---------- }

function TTasksForm.NeuronSum(X1, X2: Integer): Integer;
begin
  Result := X1 * sbW1.Position + X2 * sbW2.Position;
end;

function TTasksForm.NeuronOut(X1, X2: Integer): Integer;
begin
  Result := Ord(NeuronSum(X1, X2) >= sbW3.Position);
end;

function TTasksForm.Goal(X1, X2: Integer): Integer;
begin
  case rgGoal.ItemIndex of
    0: Result := X1 and X2;
    1: Result := X1 or X2;
  else
    Result := X1 and (1 - X2);
  end;
end;

procedure TTasksForm.NeuronChange(Sender: TObject);
const
  HEADER: array[0..4] of string = ('x1', 'x2', 'S', 'y', 'Нужно');
var
  i, X1, X2: Integer;
begin
  lblW1.Caption := Format('Вес w1 = %d', [sbW1.Position]);
  lblW2.Caption := Format('Вес w2 = %d', [sbW2.Position]);
  lblW3.Caption := Format('Порог Q = %d', [sbW3.Position]);
  for i := 0 to 4 do
    gridNeuron.Cells[i, 0] := HEADER[i];
  for i := 0 to 3 do
  begin
    X1 := i div 2;
    X2 := i mod 2;
    gridNeuron.Cells[0, i + 1] := IntToStr(X1);
    gridNeuron.Cells[1, i + 1] := IntToStr(X2);
    gridNeuron.Cells[2, i + 1] := IntToStr(NeuronSum(X1, X2));
    gridNeuron.Cells[3, i + 1] := IntToStr(NeuronOut(X1, X2));
    gridNeuron.Cells[4, i + 1] := IntToStr(Goal(X1, X2));
    if NeuronOut(X1, X2) = Goal(X1, X2) then
      gridNeuron.Objects[3, i + 1] := TObject(CELL_OK)
    else
      gridNeuron.Objects[3, i + 1] := TObject(CELL_BAD);
  end;
  gridNeuron.Invalidate;
  pbNeuron.Invalidate;
end;

{ Рисунок: толщина линии - величина веса, цвет - его знак }
procedure TTasksForm.pbNeuronPaint(Sender: TObject);

  procedure Circle(X, Y, R: Integer; Active: Boolean; const S: string);
  begin
    with pbNeuron.Canvas do
    begin
      Pen.Color := clDeep;
      Pen.Width := Dpi(2);
      Brush.Color := clWhite;
      Font.Color := clInk;
      if Active then
      begin
        Brush.Color := clAccent;
        Font.Color := clWhite;
      end;
      Ellipse(X - R, Y - R, X + R, Y + R);
      TextOut(X - TextWidth(S) div 2, Y - TextHeight(S) div 2, S);
      Brush.Color := clWhite;
      Font.Color := clInk;
    end;
  end;

  procedure Link(X1, Y1, X2, Y2, Weight: Integer; const S: string);
  begin
    with pbNeuron.Canvas do
    begin
      Pen.Color := clTeal;
      if Weight < 0 then Pen.Color := clBad;
      if Weight = 0 then Pen.Color := clSilver;
      Pen.Width := Dpi(1 + 2 * Abs(Weight));
      MoveTo(X1, Y1);
      LineTo(X2, Y2);
      if S <> '' then
        TextOut((X1 + X2 - TextWidth(S)) div 2, (Y1 + Y2) div 2 - Dpi(34), S);
    end;
  end;

var
  A, B, S, Y, H, W: Integer;
begin
  A := Ord(cbX1.Checked);
  B := Ord(cbX2.Checked);
  S := NeuronSum(A, B);
  Y := NeuronOut(A, B);
  W := pbNeuron.Width;
  H := pbNeuron.Height;
  with pbNeuron.Canvas do
  begin
    Font.Assign(pbNeuron.Font);
    Brush.Color := clWhite;
    Pen.Color := clSilver;
    Pen.Width := 1;
    Rectangle(0, 0, W, H);
    Link(Dpi(60), H div 4, W div 2, H div 2, sbW1.Position,
      Format('w1 = %d', [sbW1.Position]));
    Link(Dpi(60), H * 3 div 4, W div 2, H div 2, sbW2.Position,
      Format('w2 = %d', [sbW2.Position]));
    Link(W div 2, H div 2, W - Dpi(60), H div 2, Y, '');
    Circle(Dpi(60), H div 4, Dpi(26), A = 1, Format('x1 = %d', [A]));
    Circle(Dpi(60), H * 3 div 4, Dpi(26), B = 1, Format('x2 = %d', [B]));
    Circle(W div 2, H div 2, Dpi(42), Y = 1, Format('S = %d', [S]));
    Circle(W - Dpi(60), H div 2, Dpi(26), Y = 1, Format('y = %d', [Y]));
    if Y = 1 then
      TextOut(Dpi(14), H - Dpi(30), Format(
        'S = %d, это не меньше порога %d: нейрон активен', [S, sbW3.Position]))
    else
      TextOut(Dpi(14), H - Dpi(30), Format(
        'S = %d, это меньше порога %d: нейрон молчит', [S, sbW3.Position]));
  end;
end;

{ ---------- Задание 7: порядок шагов ---------- }

procedure TTasksForm.lbStepsDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
begin
  with lbSteps.Canvas do
  begin
    Brush.Color := clWhite;
    if odSelected in State then Brush.Color := clNote;
    FillRect(ARect);
    Font.Color := clInk;
    TextOut(ARect.Left + Dpi(12), ARect.Top + Dpi(10),
      Format('%d.  %s', [Index + 1, lbSteps.Items[Index]]));
  end;
end;

procedure TTasksForm.MixSteps;
var
  i: Integer;
begin
  lbSteps.Items.Clear;
  for i := 0 to 5 do
    lbSteps.Items.Add(STEPS[MIXED[i]]);
end;

procedure TTasksForm.MoveStep(Delta: Integer);
var
  i: Integer;
begin
  i := lbSteps.ItemIndex;
  if (i < 0) or (i + Delta < 0) or (i + Delta > 5) then Exit;
  lbSteps.Items.Exchange(i, i + Delta);
  lbSteps.ItemIndex := i + Delta;
  lbSteps.Invalidate;
end;

procedure TTasksForm.btnUpClick(Sender: TObject);
begin
  MoveStep(-1);
end;

procedure TTasksForm.btnDownClick(Sender: TObject);
begin
  MoveStep(1);
end;

end.
