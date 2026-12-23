unit uTheory;

{ Теория. Текст параграфа читается из файла content\theory\pN.txt и
  собирается на форме из надписей, рисунков и таблиц.
  Вид строки определяет её первый символ:
    =  название параграфа       #  подзаголовок
    -  пункт списка             >  определение
    !  рисунок | подпись        |  строка таблицы
    ?  вопрос для самопроверки  остальное - обычный абзац }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids;

type
  TTheoryForm = class(TForm)
    pnlLeft: TPanel;
    lbParas: TListBox;
    pnlActions: TPanel;
    cbDone: TCheckBox;
    btnTasks: TButton;
    btnVideo: TButton;
    pnlRight: TPanel;
    pnlTools: TPanel;
    btnPrev: TButton;
    btnNext: TButton;
    lblPos: TLabel;
    lblSize: TLabel;
    btnSmaller: TButton;
    btnBigger: TButton;
    sbText: TScrollBox;
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure lbParasClick(Sender: TObject);
    procedure lbParasDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure cbDoneClick(Sender: TObject);
    procedure btnPrevClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure btnSmallerClick(Sender: TObject);
    procedure btnBiggerClick(Sender: TObject);
    procedure btnTasksClick(Sender: TObject);
    procedure btnVideoClick(Sender: TObject);
  private
    FPara: Integer;       // открытый параграф
    FFontSize: Integer;   // размер основного текста
    FTop: Integer;        // где разместить следующий элемент
    FQuestions: Integer;  // сколько вопросов уже выведено
    procedure ShowPara(Number: Integer);
    procedure ScrollText(Delta: Integer);
    function AddLabel(const S: string; X, W, Size: Integer; Bold: Boolean;
      TextColor: TColor): TLabel;
    procedure AddNote(S: string);
    procedure AddPicture(S: string);
    procedure AddTable(Rows: TStrings);
    procedure GridDrawCell(Sender: TObject; ACol, ARow: Integer; ARect: TRect;
      State: TGridDrawState);
  public
    procedure OpenPara(Number: Integer);
    property Para: Integer read FPara;
  end;

var
  TheoryForm: TTheoryForm;

implementation

uses uData, uTasks, uVideo, uMain;

{$R *.dfm}

const
  TEXT_LEFT  = 32;    // отступ текста слева
  TEXT_WIDTH = 720;   // ширина колонки текста, равна ширине рисунков

  // С какого задания начинаются задания параграфа
  FIRST_TASK: array[1..PARA_COUNT] of Integer = (1, 3, 4, 6, 7, 8);
  // Номер видео к параграфу, 0 - видео нет
  PARA_VIDEO: array[1..PARA_COUNT] of Integer = (0, 0, 0, 1, 2, 0);

procedure TTheoryForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  FPara := 1;
  FFontSize := 11;
  sbText.DoubleBuffered := True;
  lbParas.ItemHeight := Dpi(64);
  for i := 0 to PARA_COUNT - 1 do
    lbParas.Items.Add(MainForm.miTheory.Items[i].Caption);
end;

procedure TTheoryForm.OpenPara(Number: Integer);
begin
  ShowPara(Number);
  ShowModal;
end;

procedure TTheoryForm.ShowPara(Number: Integer);
var
  Lines, Table: TStringList;
  S: string;
  i, Y: Integer;
begin
  FPara := Number;
  FQuestions := 0;
  FTop := Dpi(20);
  lbParas.ItemIndex := Number - 1;
  cbDone.Checked := ParaDone[Number];
  btnPrev.Enabled := Number > 1;
  btnNext.Enabled := Number < PARA_COUNT;
  btnVideo.Enabled := PARA_VIDEO[Number] > 0;
  lblPos.Caption := Format('Параграф %d из %d', [Number, PARA_COUNT]);

  sbText.Visible := False;
  sbText.VertScrollBar.Position := 0;
  while sbText.ControlCount > 0 do
    sbText.Controls[0].Free;

  Lines := TStringList.Create;
  Table := TStringList.Create;
  try
    LoadText(Format('theory\p%d.txt', [Number]), Lines);
    for i := 0 to Lines.Count - 1 do
    begin
      S := Trim(Lines[i]);
      if S = '' then Continue;
      if S[1] = '|' then
      begin
        Table.Add(Copy(S, 2, MaxInt));
        Continue;
      end;
      if Table.Count > 0 then
      begin
        AddTable(Table);
        Table.Clear;
      end;
      case S[1] of
        '=': AddLabel(Trim(Copy(S, 2, MaxInt)), 0, TEXT_WIDTH, FFontSize + 9,
               True, clInk);
        '#': begin
               FTop := FTop + Dpi(14);
               AddLabel(Trim(Copy(S, 2, MaxInt)), 0, TEXT_WIDTH, FFontSize + 4,
                 True, clTeal);
             end;
        '-': begin
               Y := FTop;
               AddLabel('•', 6, 16, FFontSize, True, clAccent);
               FTop := Y;
               AddLabel(Trim(Copy(S, 2, MaxInt)), 24, TEXT_WIDTH - 24,
                 FFontSize, False, clInk);
             end;
        '>': AddNote(Trim(Copy(S, 2, MaxInt)));
        '!': AddPicture(Trim(Copy(S, 2, MaxInt)));
        '?': begin
               if FQuestions = 0 then
               begin
                 FTop := FTop + Dpi(14);
                 AddLabel('Вопросы для самопроверки', 0, TEXT_WIDTH,
                   FFontSize + 4, True, clTeal);
               end;
               Inc(FQuestions);
               AddLabel(IntToStr(FQuestions) + '. ' + Trim(Copy(S, 2, MaxInt)),
                 0, TEXT_WIDTH, FFontSize, False, clInk);
             end;
      else
        AddLabel(S, 0, TEXT_WIDTH, FFontSize, False, clInk);
      end;
    end;
    AddLabel(' ', 0, TEXT_WIDTH, FFontSize, False, clInk);   // поле внизу
  finally
    Table.Free;
    Lines.Free;
  end;
  sbText.Visible := True;
end;

{ Надпись с переносом по словам, под ней остаётся промежуток }
function TTheoryForm.AddLabel(const S: string; X, W, Size: Integer;
  Bold: Boolean; TextColor: TColor): TLabel;
begin
  Result := TLabel.Create(sbText);
  Result.Parent := sbText;
  Result.AutoSize := False;
  Result.WordWrap := True;
  Result.ShowAccelChar := False;
  Result.Transparent := True;
  Result.Font.Size := Size;
  Result.Font.Color := TextColor;
  if Bold then Result.Font.Style := [fsBold];
  Result.Caption := S;
  Canvas.Font.Assign(Result.Font);
  Result.SetBounds(Dpi(TEXT_LEFT + X), FTop, Dpi(W),
    TextHeightOf(Canvas, S, Dpi(W)));
  FTop := FTop + Result.Height + Dpi(10);
end;

{ Определение: цветная подложка, термин выделен жирным }
procedure TTheoryForm.AddNote(S: string);
var
  Back, Strip: TShape;
  P, Start: Integer;
begin
  Start := FTop;
  Back := TShape.Create(sbText);
  Back.Parent := sbText;
  Back.Brush.Color := clNote;
  Back.Pen.Style := psClear;
  Strip := TShape.Create(sbText);
  Strip.Parent := sbText;
  Strip.Brush.Color := clAccent;
  Strip.Pen.Style := psClear;

  FTop := FTop + Dpi(10);
  P := Pos(' — ', S);
  if (P > 0) and (P < 50) then
  begin
    AddLabel(Copy(S, 1, P - 1), 20, TEXT_WIDTH - 36, FFontSize, True, clInk);
    FTop := FTop - Dpi(8);
    Delete(S, 1, P + 2);
    S := AnsiUpperCase(Copy(S, 1, 1)) + Copy(S, 2, MaxInt);
  end;
  AddLabel(S, 20, TEXT_WIDTH - 36, FFontSize, False, clInk);

  Back.SetBounds(Dpi(TEXT_LEFT), Start, Dpi(TEXT_WIDTH), FTop - Start);
  Strip.SetBounds(Dpi(TEXT_LEFT), Start, Dpi(5), FTop - Start);
  FTop := FTop + Dpi(12);
end;

procedure TTheoryForm.AddPicture(S: string);
var
  Image: TImage;
begin
  Image := TImage.Create(sbText);
  Image.Parent := sbText;
  LoadPicture(Image, NextPart(S, '|'));
  Image.Stretch := True;
  Image.SetBounds(Dpi(TEXT_LEFT), FTop + Dpi(4), Dpi(Image.Picture.Width),
    Dpi(Image.Picture.Height));
  FTop := FTop + Image.Height + Dpi(10);
  AddLabel(Trim(S), 0, TEXT_WIDTH, FFontSize - 1, False, clMuted);
  FTop := FTop + Dpi(6);
end;

{ Таблица: ширина столбцов зависит от длины текста в них }
procedure TTheoryForm.AddTable(Rows: TStrings);
var
  Grid: TStringGrid;
  S: string;
  C, R, H, Total, RowH: Integer;
  Len: array[0..9] of Integer;
begin
  Grid := TStringGrid.Create(sbText);
  Grid.Parent := sbText;
  Grid.Enabled := False;              // только для чтения, не мешает прокрутке
  Grid.DefaultDrawing := False;
  Grid.OnDrawCell := GridDrawCell;
  Grid.BorderStyle := bsNone;
  Grid.ScrollBars := ssNone;
  Grid.FixedCols := 0;
  Grid.FixedRows := 0;
  Grid.Font.Size := FFontSize - 1;
  Grid.RowCount := Rows.Count;

  Grid.ColCount := 1;
  for R := 0 to Rows.Count - 1 do
  begin
    S := Trim(Rows[R]);
    if S[Length(S)] = '|' then Delete(S, Length(S), 1);
    C := 0;
    while S <> '' do
    begin
      if C >= Grid.ColCount then Grid.ColCount := C + 1;
      Grid.Cells[C, R] := NextPart(S, '|');
      Inc(C);
    end;
  end;

  Total := 0;
  for C := 0 to Grid.ColCount - 1 do
  begin
    Len[C] := 8;
    for R := 0 to Grid.RowCount - 1 do
      if Length(Grid.Cells[C, R]) > Len[C] then
        Len[C] := Length(Grid.Cells[C, R]);
    if Len[C] > 40 then Len[C] := 40;
    Total := Total + Len[C];
  end;
  for C := 0 to Grid.ColCount - 1 do
    Grid.ColWidths[C] := Dpi(TEXT_WIDTH) * Len[C] div Total - 1;

  H := 0;
  for R := 0 to Grid.RowCount - 1 do
  begin
    RowH := 0;
    Canvas.Font.Assign(Grid.Font);
    if R = 0 then Canvas.Font.Style := [fsBold];
    for C := 0 to Grid.ColCount - 1 do
      if TextHeightOf(Canvas, Grid.Cells[C, R],
        Grid.ColWidths[C] - Dpi(16)) > RowH then
        RowH := TextHeightOf(Canvas, Grid.Cells[C, R],
          Grid.ColWidths[C] - Dpi(16));
    Grid.RowHeights[R] := RowH + Dpi(12);
    H := H + Grid.RowHeights[R] + 1;
  end;
  Grid.SetBounds(Dpi(TEXT_LEFT), FTop + Dpi(4), Dpi(TEXT_WIDTH), H);
  FTop := FTop + H + Dpi(20);
end;

procedure TTheoryForm.GridDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
begin
  DrawTableCell(Sender as TStringGrid, ACol, ARow, ARect, 0);
end;

{ Прокрутка колесом мыши и клавишами }

procedure TTheoryForm.ScrollText(Delta: Integer);
begin
  sbText.VertScrollBar.Position := sbText.VertScrollBar.Position + Delta;
end;

procedure TTheoryForm.FormMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  ScrollText(-WheelDelta div 2);
  Handled := True;
end;

procedure TTheoryForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_NEXT:   ScrollText(sbText.ClientHeight - Dpi(60));
    VK_PRIOR:  ScrollText(Dpi(60) - sbText.ClientHeight);
    VK_ESCAPE: Close;
  else
    Exit;
  end;
  Key := 0;
end;

{ Список параграфов и кнопки }

procedure TTheoryForm.lbParasClick(Sender: TObject);
begin
  if lbParas.ItemIndex + 1 <> FPara then ShowPara(lbParas.ItemIndex + 1);
end;

procedure TTheoryForm.lbParasDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  S: string;
  R: TRect;
begin
  S := lbParas.Items[Index];
  with lbParas.Canvas do
  begin
    Brush.Color := clWhite;
    if Index + 1 = FPara then Brush.Color := clNote;
    FillRect(ARect);
    if Index + 1 = FPara then
    begin
      Brush.Color := clAccent;
      FillRect(Rect(ARect.Left, ARect.Top, ARect.Left + Dpi(5),
        ARect.Bottom));
      Brush.Color := clNote;
    end;
    R := Rect(ARect.Left + Dpi(16), ARect.Top + Dpi(6),
      ARect.Right - Dpi(10), ARect.Bottom);
    Font.Color := clInk;
    DrawText(Handle, PChar(S), Length(S), R, DT_WORDBREAK or DT_NOPREFIX);
    if ParaDone[Index + 1] then
    begin
      Font.Color := clOk;
      TextOut(R.Left, ARect.Bottom - Dpi(22), 'изучен');
    end;
  end;
end;

procedure TTheoryForm.cbDoneClick(Sender: TObject);
begin
  ParaDone[FPara] := cbDone.Checked;
  lbParas.Invalidate;
end;

procedure TTheoryForm.btnPrevClick(Sender: TObject);
begin
  ShowPara(FPara - 1);
end;

procedure TTheoryForm.btnNextClick(Sender: TObject);
begin
  ShowPara(FPara + 1);
end;

procedure TTheoryForm.btnSmallerClick(Sender: TObject);
begin
  if FFontSize > 9 then Dec(FFontSize);
  ShowPara(FPara);
end;

procedure TTheoryForm.btnBiggerClick(Sender: TObject);
begin
  if FFontSize < 18 then Inc(FFontSize);
  ShowPara(FPara);
end;

procedure TTheoryForm.btnTasksClick(Sender: TObject);
begin
  TasksForm.OpenTask(FIRST_TASK[FPara]);
end;

procedure TTheoryForm.btnVideoClick(Sender: TObject);
begin
  VideoForm.OpenVideo(PARA_VIDEO[FPara]);
end;

end.
