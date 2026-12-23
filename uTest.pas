unit uTest;

{ Тест: вопросы читаются из content\test.txt.
    ? вопрос   & рисунок   + верный ответ   - неверный ответ
  Один верный ответ - показываем RadioButton, несколько - CheckBox. }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, Grids;

type
  TQuestion = record
    Text: string;
    Picture: string;
    Count: Integer;                          // сколько вариантов
    Multi: Boolean;                          // несколько верных ответов
    Answers: array[0..4] of string;
    Right: array[0..4] of Boolean;           // верные варианты
    Chosen: array[0..4] of Boolean;          // выбор ученика
  end;

  TTestForm = class(TForm)
    pnlQuiz: TPanel;
    pnlHead: TPanel;
    lblCounter: TLabel;
    pbTest: TProgressBar;
    gridMap: TStringGrid;
    lblQuestion: TLabel;
    imgQuestion: TImage;
    rb1: TRadioButton;
    rb2: TRadioButton;
    rb3: TRadioButton;
    rb4: TRadioButton;
    rb5: TRadioButton;
    cb1: TCheckBox;
    cb2: TCheckBox;
    cb3: TCheckBox;
    cb4: TCheckBox;
    cb5: TCheckBox;
    lblNote: TLabel;
    btnPrev: TButton;
    btnNext: TButton;
    btnFinish: TButton;
    pnlResult: TPanel;
    lblPercent: TLabel;
    lblMark: TLabel;
    lblVerdict: TLabel;
    gridReview: TStringGrid;
    btnAgain: TButton;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AnswerClick(Sender: TObject);
    procedure btnPrevClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnFinishClick(Sender: TObject);
    procedure btnAgainClick(Sender: TObject);
    procedure gridMapDrawCell(Sender: TObject; ACol, ARow: Integer;
      ARect: TRect; State: TGridDrawState);
    procedure gridMapSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure gridReviewDrawCell(Sender: TObject; ACol, ARow: Integer;
      ARect: TRect; State: TGridDrawState);
  private
    FQuestions: array of TQuestion;
    FCurrent: Integer;
    FLoading: Boolean;        // вопрос выводится, нажатия не учитывать
    FRadio: array[0..4] of TRadioButton;
    FCheck: array[0..4] of TCheckBox;
    procedure LoadQuestions;
    procedure StartTest;
    procedure ShowQuestion(Index: Integer);
    procedure ShowReview(RightCount: Integer);
    function IsAnswered(Index: Integer): Boolean;
    function IsRight(Index: Integer): Boolean;
    function AnswerText(Index: Integer; RightOnes: Boolean): string;
  end;

var
  TestForm: TTestForm;

implementation

uses uData;

{$R *.dfm}

procedure TTestForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  Randomize;
  for i := 0 to 4 do
  begin
    FRadio[i] := FindComponent('rb' + IntToStr(i + 1)) as TRadioButton;
    FCheck[i] := FindComponent('cb' + IntToStr(i + 1)) as TCheckBox;
  end;
  LoadQuestions;
  gridMap.ColCount := Length(FQuestions);
  pbTest.Max := Length(FQuestions);
end;

procedure TTestForm.LoadQuestions;
var
  Lines: TStringList;
  S: string;
  i, N: Integer;
begin
  Lines := TStringList.Create;
  try
    LoadText('test.txt', Lines);
    N := 0;
    for i := 0 to Lines.Count - 1 do
    begin
      S := Trim(Lines[i]);
      if S = '' then Continue;
      if S[1] = '?' then
      begin
        Inc(N);
        SetLength(FQuestions, N);
        FQuestions[N - 1].Text := Trim(Copy(S, 2, MaxInt));
      end
      else if N > 0 then
        with FQuestions[N - 1] do
          if S[1] = '&' then
            Picture := Trim(Copy(S, 2, MaxInt))
          else if Count <= High(Answers) then
          begin
            Answers[Count] := Trim(Copy(S, 2, MaxInt));
            Right[Count] := S[1] = '+';
            Inc(Count);
          end;
    end;
  finally
    Lines.Free;
  end;
end;

procedure TTestForm.FormShow(Sender: TObject);
begin
  StartTest;
end;

{ Новая попытка: ответы стёрты, варианты перемешаны }
procedure TTestForm.StartTest;
var
  i, j, k, RightCount: Integer;
  S: string;
  B: Boolean;
begin
  for i := 0 to High(FQuestions) do
    with FQuestions[i] do
    begin
      RightCount := 0;
      for j := Count - 1 downto 0 do
      begin
        k := Random(j + 1);
        S := Answers[j];  Answers[j] := Answers[k];  Answers[k] := S;
        B := Right[j];    Right[j] := Right[k];      Right[k] := B;
        Chosen[j] := False;
      end;
      for j := 0 to Count - 1 do
        if Right[j] then Inc(RightCount);
      Multi := RightCount > 1;
    end;
  pnlResult.Visible := False;
  pnlQuiz.Visible := True;
  btnNext.Default := True;
  if Length(FQuestions) > 0 then ShowQuestion(0);
end;

procedure TTestForm.ShowQuestion(Index: Integer);
var
  i, Done: Integer;
begin
  FCurrent := Index;
  FLoading := True;
  with FQuestions[Index] do
  begin
    lblQuestion.Caption := Text;
    for i := 0 to 4 do
    begin
      FRadio[i].Visible := (not Multi) and (i < Count);
      FCheck[i].Visible := Multi and (i < Count);
      if i < Count then
      begin
        FRadio[i].Caption := Answers[i];
        FCheck[i].Caption := Answers[i];
      end;
      FRadio[i].Checked := Chosen[i] and not Multi;
      FCheck[i].Checked := Chosen[i] and Multi;
      if Picture <> '' then
        FRadio[i].Width := imgQuestion.Left - FRadio[i].Left - Dpi(12)
      else
        FRadio[i].Width := pnlQuiz.Width - 2 * FRadio[i].Left;
    end;
    LoadPicture(imgQuestion, Picture);
    imgQuestion.Visible := Picture <> '';
    if Multi then
      lblNote.Caption := 'Отметьте все верные варианты.'
    else
      lblNote.Caption := 'Выберите один вариант.';
  end;
  FLoading := False;

  Done := 0;
  for i := 0 to High(FQuestions) do
    if IsAnswered(i) then Inc(Done);
  pbTest.Position := Done;
  lblCounter.Caption := Format('Вопрос %d из %d', [Index + 1,
    Length(FQuestions)]);
  btnPrev.Enabled := Index > 0;
  btnNext.Enabled := Index < High(FQuestions);
  gridMap.Col := Index;
  gridMap.Invalidate;
end;

procedure TTestForm.AnswerClick(Sender: TObject);
var
  i: Integer;
begin
  if FLoading then Exit;
  with FQuestions[FCurrent] do
    for i := 0 to Count - 1 do
      if Multi then
        Chosen[i] := FCheck[i].Checked
      else
        Chosen[i] := FRadio[i].Checked;
  gridMap.Invalidate;
end;

function TTestForm.IsAnswered(Index: Integer): Boolean;
var
  i: Integer;
begin
  Result := False;
  for i := 0 to FQuestions[Index].Count - 1 do
    if FQuestions[Index].Chosen[i] then Result := True;
end;

{ Ответ засчитан, если выбраны все верные варианты и ни одного лишнего }
function TTestForm.IsRight(Index: Integer): Boolean;
var
  i: Integer;
begin
  Result := True;
  with FQuestions[Index] do
    for i := 0 to Count - 1 do
      if Chosen[i] <> Right[i] then Result := False;
end;

procedure TTestForm.btnPrevClick(Sender: TObject);
begin
  ShowQuestion(FCurrent - 1);
end;

procedure TTestForm.btnNextClick(Sender: TObject);
begin
  ShowQuestion(FCurrent + 1);
end;

{ Полоса с номерами вопросов: щелчок открывает вопрос }

procedure TTestForm.gridMapSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
  if (ACol <> FCurrent) and (ACol < Length(FQuestions)) then
    ShowQuestion(ACol);
end;

procedure TTestForm.gridMapDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
var
  S: string;
begin
  if ACol >= Length(FQuestions) then Exit;
  S := IntToStr(ACol + 1);
  with gridMap.Canvas do
  begin
    Brush.Color := clWhite;
    Font.Color := clInk;
    if IsAnswered(ACol) then Brush.Color := clOkBg;
    if ACol = FCurrent then
    begin
      Brush.Color := clDeep;
      Font.Color := clWhite;
    end;
    FillRect(ARect);
    TextOut((ARect.Left + ARect.Right - TextWidth(S)) div 2,
      (ARect.Top + ARect.Bottom - TextHeight(S)) div 2, S);
  end;
end;

{ ---------- Результат ---------- }

procedure TTestForm.btnFinishClick(Sender: TObject);
var
  i, RightCount, Missed: Integer;
begin
  RightCount := 0;
  Missed := 0;
  for i := 0 to High(FQuestions) do
  begin
    if IsRight(i) then Inc(RightCount);
    if not IsAnswered(i) then Inc(Missed);
  end;
  if (Missed > 0) and (MessageDlg(Format('Вопросов без ответа: %d. ' +
    'Завершить тест?', [Missed]), mtConfirmation, [mbYes, mbNo], 0) <> mrYes)
  then
    Exit;
  ShowReview(RightCount);
end;

{ Тексты верных вариантов или вариантов, выбранных учеником }
function TTestForm.AnswerText(Index: Integer; RightOnes: Boolean): string;
var
  i: Integer;
begin
  Result := '';
  with FQuestions[Index] do
    for i := 0 to Count - 1 do
      if (RightOnes and Right[i]) or (not RightOnes and Chosen[i]) then
      begin
        if Result <> '' then Result := Result + '; ';
        Result := Result + Answers[i];
      end;
  if Result = '' then Result := 'нет ответа';
end;

procedure TTestForm.ShowReview(RightCount: Integer);
var
  i, C, H, RowH, Percent, Mark: Integer;
begin
  Percent := Round(100 * RightCount / Length(FQuestions));
  Mark := PercentToMark(Percent);
  TestPercent := Percent;

  lblPercent.Caption := Format('%d%%', [Percent]);
  lblMark.Caption := Format('Балл: %d из 10. Верных ответов: %d из %d',
    [Mark, RightCount, Length(FQuestions)]);
  case Mark of
    9..10: lblVerdict.Caption := 'Отлично: раздел усвоен.';
    7..8:  lblVerdict.Caption := 'Хорошо. Разберите ошибки в таблице ниже.';
    5..6:  lblVerdict.Caption := 'Удовлетворительно. Повторите параграфы, ' +
             'в которых были ошибки.';
  else
    lblVerdict.Caption := 'Материал не усвоен. Перечитайте раздел и ' +
      'пройдите тест ещё раз.';
  end;

  gridReview.RowCount := Length(FQuestions) + 1;
  gridReview.ColWidths[0] := Dpi(40);
  gridReview.ColWidths[1] := Dpi(320);
  gridReview.ColWidths[2] := Dpi(240);
  gridReview.ColWidths[3] := Dpi(246);
  gridReview.Cells[0, 0] := '№';
  gridReview.Cells[1, 0] := 'Вопрос';
  gridReview.Cells[2, 0] := 'Ваш ответ';
  gridReview.Cells[3, 0] := 'Верный ответ';
  Canvas.Font.Assign(gridReview.Font);
  for i := 0 to High(FQuestions) do
  begin
    gridReview.Cells[0, i + 1] := IntToStr(i + 1);
    gridReview.Cells[1, i + 1] := FQuestions[i].Text;
    gridReview.Cells[2, i + 1] := AnswerText(i, False);
    gridReview.Cells[3, i + 1] := AnswerText(i, True);
    if IsRight(i) then
      gridReview.Objects[2, i + 1] := TObject(CELL_OK)
    else
      gridReview.Objects[2, i + 1] := TObject(CELL_BAD);
    RowH := 0;
    for C := 1 to 3 do
    begin
      H := TextHeightOf(Canvas, gridReview.Cells[C, i + 1],
        gridReview.ColWidths[C] - Dpi(16));
      if H > RowH then RowH := H;
    end;
    gridReview.RowHeights[i + 1] := RowH + Dpi(12);
  end;
  gridReview.TopRow := 1;

  pnlQuiz.Visible := False;
  pnlResult.Visible := True;
end;

procedure TTestForm.gridReviewDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
begin
  DrawTableCell(gridReview, ACol, ARow, ARect,
    Integer(gridReview.Objects[ACol, ARow]));
end;

procedure TTestForm.btnAgainClick(Sender: TObject);
begin
  StartTest;
end;

end.
