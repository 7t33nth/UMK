unit uCross;

{ Кроссворд. Слова читаются из content\crossword.txt, вид строки:
    ряд;столбец;г или в;СЛОВО;вопрос     (г - по горизонтали) }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids;

type
  TWord = record
    Row, Col, Number: Integer;
    Across: Boolean;
    Text, Clue: string;
  end;

  TCrossForm = class(TForm)
    lblClue: TLabel;
    gridCross: TStringGrid;
    lblAcross: TLabel;
    lbAcross: TListBox;
    lblDown: TLabel;
    lbDown: TListBox;
    btnCheck: TButton;
    btnLetter: TButton;
    btnClear: TButton;
    lblResult: TLabel;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure gridCrossDrawCell(Sender: TObject; ACol, ARow: Integer;
      ARect: TRect; State: TGridDrawState);
    procedure gridCrossSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure gridCrossKeyPress(Sender: TObject; var Key: Char);
    procedure gridCrossKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lbAcrossClick(Sender: TObject);
    procedure lbDownClick(Sender: TObject);
    procedure btnCheckClick(Sender: TObject);
    procedure btnLetterClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
  private
    FWords: array of TWord;
    FCurrent: Integer;              // выбранное слово
    FJumping: Boolean;              // программа сама переставляет курсор
    FLetters: TStringList;          // верные буквы: 'столбец,ряд=буква'
    procedure LoadWords;
    procedure NumberWords;
    procedure SelectWord(Index: Integer);
    procedure ShowCurrentWord;
    procedure SelectFromList(List: TListBox);
    procedure PutLetter(Letter: string);
    procedure MoveCursor(Delta: Integer);
    function Answer(ACol, ARow: Integer): string;
    function FindWord(ACol, ARow: Integer; Across: Boolean): Integer;
    function InWord(Index, ACol, ARow: Integer): Boolean;
    function WordSolved(Index: Integer): Boolean;
  end;

var
  CrossForm: TCrossForm;

implementation

uses uData;

{$R *.dfm}

const
  ALPHABET = 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ';

procedure TCrossForm.FormCreate(Sender: TObject);
begin
  FLetters := TStringList.Create;
  LoadWords;
  NumberWords;
  if Length(FWords) > 0 then SelectWord(0);
end;

procedure TCrossForm.FormDestroy(Sender: TObject);
begin
  FLetters.Free;
end;

procedure TCrossForm.LoadWords;
var
  Lines: TStringList;
  S: string;
  i, k, C, R: Integer;
begin
  Lines := TStringList.Create;
  try
    LoadText('crossword.txt', Lines);
    SetLength(FWords, Lines.Count);
    for i := 0 to Lines.Count - 1 do
    begin
      S := Lines[i];
      FWords[i].Row := StrToInt(NextPart(S, ';'));
      FWords[i].Col := StrToInt(NextPart(S, ';'));
      FWords[i].Across := NextPart(S, ';') = 'г';
      FWords[i].Text := NextPart(S, ';');
      FWords[i].Clue := Trim(S);
      for k := 0 to Length(FWords[i].Text) - 1 do
      begin
        C := FWords[i].Col;
        R := FWords[i].Row;
        if FWords[i].Across then C := C + k else R := R + k;
        FLetters.Values[Format('%d,%d', [C, R])] := FWords[i].Text[k + 1];
      end;
    end;
  finally
    Lines.Free;
  end;
end;

{ Номера идут по рядам сверху вниз. Если из клетки начинаются два слова,
  номер у них общий. Слова в файле уже стоят в этом порядке. }
procedure TCrossForm.NumberWords;
var
  i, N: Integer;
  S: string;
begin
  N := 0;
  for i := 0 to High(FWords) do
  begin
    if (i = 0) or (FWords[i].Row <> FWords[i - 1].Row) or
      (FWords[i].Col <> FWords[i - 1].Col) then
      Inc(N);
    FWords[i].Number := N;
    S := Format('%d. %s (%d)', [N, FWords[i].Clue, Length(FWords[i].Text)]);
    if FWords[i].Across then
      lbAcross.Items.AddObject(S, TObject(i))
    else
      lbDown.Items.AddObject(S, TObject(i));
  end;
end;

{ Верная буква клетки, пустая строка - клетка вне кроссворда }
function TCrossForm.Answer(ACol, ARow: Integer): string;
begin
  Result := FLetters.Values[Format('%d,%d', [ACol, ARow])];
end;

function TCrossForm.InWord(Index, ACol, ARow: Integer): Boolean;
begin
  with FWords[Index] do
    if Across then
      Result := (ARow = Row) and (ACol >= Col) and (ACol < Col + Length(Text))
    else
      Result := (ACol = Col) and (ARow >= Row) and (ARow < Row + Length(Text));
end;

function TCrossForm.FindWord(ACol, ARow: Integer; Across: Boolean): Integer;
var
  i: Integer;
begin
  Result := -1;
  for i := 0 to High(FWords) do
    if (FWords[i].Across = Across) and InWord(i, ACol, ARow) then Result := i;
end;

function TCrossForm.WordSolved(Index: Integer): Boolean;
var
  k: Integer;
begin
  Result := True;
  with FWords[Index] do
    for k := 0 to Length(Text) - 1 do
      if Across then
        Result := Result and (gridCross.Cells[Col + k, Row] = Text[k + 1])
      else
        Result := Result and (gridCross.Cells[Col, Row + k] = Text[k + 1]);
end;

{ ---------- Выбор слова ---------- }

procedure TCrossForm.SelectWord(Index: Integer);
begin
  FCurrent := Index;
  FJumping := True;      // по пути курсор может пройти через пустую клетку
  gridCross.Col := FWords[Index].Col;
  gridCross.Row := FWords[Index].Row;
  FJumping := False;
  ShowCurrentWord;
end;

procedure TCrossForm.ShowCurrentWord;
const
  DIRECTION: array[Boolean] of string = ('по вертикали', 'по горизонтали');
begin
  with FWords[FCurrent] do
  begin
    lblClue.Caption := Format('%d %s. %s (букв: %d)',
      [Number, DIRECTION[Across], Clue, Length(Text)]);
    if Across then
    begin
      lbAcross.ItemIndex := lbAcross.Items.IndexOfObject(TObject(FCurrent));
      lbDown.ItemIndex := -1;
    end
    else
    begin
      lbDown.ItemIndex := lbDown.Items.IndexOfObject(TObject(FCurrent));
      lbAcross.ItemIndex := -1;
    end;
  end;
  gridCross.Invalidate;
end;

procedure TCrossForm.SelectFromList(List: TListBox);
begin
  if List.ItemIndex < 0 then Exit;
  SelectWord(Integer(List.Items.Objects[List.ItemIndex]));
  gridCross.SetFocus;
end;

procedure TCrossForm.lbAcrossClick(Sender: TObject);
begin
  SelectFromList(lbAcross);
end;

procedure TCrossForm.lbDownClick(Sender: TObject);
begin
  SelectFromList(lbDown);
end;

{ Щелчок по клетке: остаёмся в текущем слове, если клетка ему принадлежит }
procedure TCrossForm.gridCrossSelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
var
  W: Integer;
begin
  if FJumping then Exit;
  CanSelect := Answer(ACol, ARow) <> '';
  if not CanSelect then Exit;
  if not InWord(FCurrent, ACol, ARow) then
  begin
    W := FindWord(ACol, ARow, FWords[FCurrent].Across);
    if W < 0 then W := FindWord(ACol, ARow, not FWords[FCurrent].Across);
    FCurrent := W;
  end;
  ShowCurrentWord;
end;

{ ---------- Ввод букв ---------- }

procedure TCrossForm.gridCrossKeyPress(Sender: TObject; var Key: Char);
var
  W: Integer;
begin
  case Key of
    #8:                                        // Backspace
      begin
        gridCross.Cells[gridCross.Col, gridCross.Row] := '';
        gridCross.Objects[gridCross.Col, gridCross.Row] := nil;
        MoveCursor(-1);
      end;
    ' ':                                       // сменить направление
      begin
        W := FindWord(gridCross.Col, gridCross.Row,
          not FWords[FCurrent].Across);
        if W >= 0 then
        begin
          FCurrent := W;
          ShowCurrentWord;
        end;
      end;
  else
    PutLetter(AnsiUpperCase(Key));
  end;
  Key := #0;
end;

procedure TCrossForm.gridCrossKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    gridCross.Cells[gridCross.Col, gridCross.Row] := '';
    gridCross.Objects[gridCross.Col, gridCross.Row] := nil;
  end;
end;

procedure TCrossForm.PutLetter(Letter: string);
begin
  if Pos(Letter, ALPHABET) = 0 then Exit;
  gridCross.Cells[gridCross.Col, gridCross.Row] := Letter;
  gridCross.Objects[gridCross.Col, gridCross.Row] := nil;
  MoveCursor(1);
end;

{ Следующая или предыдущая клетка текущего слова }
procedure TCrossForm.MoveCursor(Delta: Integer);
var
  C, R: Integer;
begin
  C := gridCross.Col;
  R := gridCross.Row;
  if FWords[FCurrent].Across then C := C + Delta else R := R + Delta;
  if InWord(FCurrent, C, R) then
  begin
    gridCross.Col := C;
    gridCross.Row := R;
  end;
end;

{ ---------- Кнопки ---------- }

procedure TCrossForm.btnCheckClick(Sender: TObject);
var
  C, R, i, Solved: Integer;
begin
  for C := 0 to gridCross.ColCount - 1 do
    for R := 0 to gridCross.RowCount - 1 do
      if gridCross.Cells[C, R] <> '' then
        if gridCross.Cells[C, R] = Answer(C, R) then
          gridCross.Objects[C, R] := TObject(CELL_OK)
        else
          gridCross.Objects[C, R] := TObject(CELL_BAD);
  Solved := 0;
  for i := 0 to High(FWords) do
    if WordSolved(i) then Inc(Solved);
  CrossPercent := Round(100 * Solved / Length(FWords));
  if Solved = Length(FWords) then
    lblResult.Caption := 'Кроссворд решён полностью!'
  else
    lblResult.Caption := Format('Отгадано слов: %d из %d (%d%%)',
      [Solved, Length(FWords), CrossPercent]);
  gridCross.Invalidate;
end;

procedure TCrossForm.btnLetterClick(Sender: TObject);
begin
  PutLetter(Answer(gridCross.Col, gridCross.Row));
  gridCross.SetFocus;
end;

procedure TCrossForm.btnClearClick(Sender: TObject);
var
  C, R: Integer;
begin
  if MessageDlg('Стереть все буквы?', mtConfirmation, [mbYes, mbNo], 0) <>
    mrYes then Exit;
  for C := 0 to gridCross.ColCount - 1 do
    for R := 0 to gridCross.RowCount - 1 do
    begin
      gridCross.Cells[C, R] := '';
      gridCross.Objects[C, R] := nil;
    end;
  lblResult.Caption := '';
  SelectWord(0);
end;

{ ---------- Рисование ---------- }

procedure TCrossForm.gridCrossDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
var
  S: string;
  i: Integer;
begin
  with gridCross.Canvas do
  begin
    Brush.Color := gridCross.Color;
    if Answer(ACol, ARow) = '' then
    begin
      FillRect(ARect);
      Exit;
    end;

    Brush.Color := clWhite;
    if InWord(FCurrent, ACol, ARow) then Brush.Color := clNote;
    case Integer(gridCross.Objects[ACol, ARow]) of
      CELL_OK:  Brush.Color := clOkBg;
      CELL_BAD: Brush.Color := clBadBg;
    end;
    Pen.Color := clMuted;
    Pen.Width := 1;
    if (ACol = gridCross.Col) and (ARow = gridCross.Row) then
    begin
      Pen.Color := clAccent;
      Pen.Width := Dpi(3);
    end;
    Rectangle(ARect.Left + 1, ARect.Top + 1, ARect.Right, ARect.Bottom);

    Font.Name := gridCross.Font.Name;
    Font.Color := clInk;
    S := gridCross.Cells[ACol, ARow];
    Brush.Style := bsClear;
    Font.Size := 13;
    Font.Style := [fsBold];
    TextOut((ARect.Left + ARect.Right - TextWidth(S)) div 2 + Dpi(2),
      ARect.Top + Dpi(8), S);
    Font.Size := 7;
    Font.Style := [];
    for i := 0 to High(FWords) do
      if (FWords[i].Col = ACol) and (FWords[i].Row = ARow) then
        TextOut(ARect.Left + Dpi(4), ARect.Top + Dpi(1),
          IntToStr(FWords[i].Number));
    Brush.Style := bsSolid;
  end;
end;

end.
