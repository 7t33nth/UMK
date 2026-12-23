unit uData;

{ Общие данные и процедуры, которыми пользуются все формы:
  пароль, цвета, результаты ученика, чтение файлов из папки content,
  рисование ячеек таблиц. }

interface

uses
  Windows, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Grids,
  ExtCtrls;

const
  APP_PASSWORD = '1956';                       // пароль на вход
  APP_AUTHOR   = 'Фамилия Имя, группа';        // впишите автора
  APP_TEACHER  = 'Фамилия И. О.';              // впишите преподавателя

  PARA_COUNT = 6;    // параграфов в разделе
  TASK_COUNT = 8;    // заданий

  // Цвета оформления (порядок байтов: синий, зелёный, красный)
  clDeep   = TColor($004C3D0F);   // тёмная сине-зелёная панель
  clDeepHi = TColor($0065531C);   // пункт меню под курсором
  clTeal   = TColor($008F8A1B);
  clAccent = TColor($003A6BF2);   // оранжевый акцент
  clPaper  = TColor($00F8F7F4);   // фон окон
  clNote   = TColor($00F4F1E6);   // фон определений
  clInk    = TColor($003B3012);   // основной текст
  clMuted  = TColor($0078705B);   // второстепенный текст
  clOk     = TColor($00578B2E);
  clBad    = TColor($002F40C8);
  clOkBg   = TColor($00E3F3DF);
  clBadBg  = TColor($00E2E2FB);

  // Пометки ячеек, хранятся в свойстве Objects таблицы
  CELL_OK  = 1;
  CELL_BAD = 2;

var
  UserName: string;                                // кто вошёл
  ParaDone: array[1..PARA_COUNT] of Boolean;       // изученные параграфы
  TaskDone: array[1..TASK_COUNT] of Boolean;       // решённые задания
  TestPercent: Integer = -1;                       // -1 = ещё не проходил
  CrossPercent: Integer = -1;

function ContentPath(const FileName: string): string;
function LoadText(const FileName: string; Lines: TStrings): Boolean;
procedure LoadPicture(Image: TImage; const FileName: string);
function PercentToMark(Percent: Integer): Integer;
function Dpi(Value: Integer): Integer;
function NextPart(var S: string; Separator: Char): string;
function TextHeightOf(Canvas: TCanvas; const S: string;
  Width: Integer): Integer;
procedure DrawTableCell(Grid: TStringGrid; ACol, ARow: Integer; R: TRect;
  Mark: Integer);

implementation

{ Папка content лежит рядом с проектом. Готовая программа может оказаться
  в подпапке (Win32\Debug), поэтому поднимаемся вверх, пока не найдём её. }
function ContentPath(const FileName: string): string;
var
  Dir: string;
  i: Integer;
begin
  Dir := ExtractFilePath(ParamStr(0));
  for i := 1 to 4 do
  begin
    if FileExists(Dir + 'content\test.txt') then Break;
    Dir := ExtractFilePath(ExcludeTrailingPathDelimiter(Dir));
  end;
  Result := Dir + 'content\' + FileName;
end;

{ Текстовые файлы учебника хранятся в кодировке Windows-1251 }
function LoadText(const FileName: string; Lines: TStrings): Boolean;
{$IFDEF UNICODE}
var
  Encoding: TEncoding;
{$ENDIF}
begin
  Lines.Clear;
  Result := FileExists(ContentPath(FileName));
  if not Result then
  begin
    MessageDlg('Не найден файл ' + ContentPath(FileName) + #13 +
      'Папка content должна лежать рядом с программой.', mtError, [mbOK], 0);
    Exit;
  end;
{$IFDEF UNICODE}
  Encoding := TEncoding.GetEncoding(1251);
  try
    Lines.LoadFromFile(ContentPath(FileName), Encoding);
  finally
    Encoding.Free;
  end;
{$ELSE}
  Lines.LoadFromFile(ContentPath(FileName));
{$ENDIF}
end;

procedure LoadPicture(Image: TImage; const FileName: string);
begin
  if FileExists(ContentPath('images\' + FileName)) then
    Image.Picture.LoadFromFile(ContentPath('images\' + FileName))
  else
    Image.Picture := nil;
end;

{ Балл от 1 до 10: 95-100% = 10, 85-94% = 9 и так далее }
function PercentToMark(Percent: Integer): Integer;
begin
  Result := (Percent + 5) div 10;
  if Result < 1 then Result := 1;
end;

{ Пересчёт размеров для экранов с крупным масштабом }
function Dpi(Value: Integer): Integer;
begin
  Result := MulDiv(Value, Screen.PixelsPerInch, 96);
end;

{ Отрезает от строки часть до разделителя }
function NextPart(var S: string; Separator: Char): string;
var
  P: Integer;
begin
  P := Pos(Separator, S);
  if P = 0 then P := Length(S) + 1;
  Result := Trim(Copy(S, 1, P - 1));
  Delete(S, 1, P);
end;

{ Высота текста, если переносить его по словам в заданной ширине }
function TextHeightOf(Canvas: TCanvas; const S: string;
  Width: Integer): Integer;
var
  R: TRect;
begin
  R := Rect(0, 0, Width, 0);
  DrawText(Canvas.Handle, PChar(S), Length(S), R,
    DT_CALCRECT or DT_WORDBREAK or DT_NOPREFIX);
  Result := R.Bottom - R.Top;
end;

{ Ячейка таблицы: строка 0 - заголовок, длинный текст переносится,
  проверенные ячейки подсвечиваются }
procedure DrawTableCell(Grid: TStringGrid; ACol, ARow: Integer; R: TRect;
  Mark: Integer);
var
  S: string;
  TextR: TRect;
  H: Integer;
begin
  S := Grid.Cells[ACol, ARow];
  with Grid.Canvas do
  begin
    Font.Assign(Grid.Font);
    Font.Color := clInk;
    Brush.Color := clWhite;
    if ARow = 0 then
    begin
      Brush.Color := clDeep;
      Font.Color := clWhite;
      Font.Style := [fsBold];
    end
    else if Mark = CELL_OK then
      Brush.Color := clOkBg
    else if Mark = CELL_BAD then
      Brush.Color := clBadBg
    else if (goRowSelect in Grid.Options) and (ARow = Grid.Row) then
      Brush.Color := clNote;
    FillRect(R);
    TextR := Rect(R.Left + Dpi(8), R.Top, R.Right - Dpi(8), R.Bottom);
    H := TextHeightOf(Grid.Canvas, S, TextR.Right - TextR.Left);
    if H < R.Bottom - R.Top then
      TextR.Top := R.Top + (R.Bottom - R.Top - H) div 2;
    DrawText(Handle, PChar(S), Length(S), TextR, DT_WORDBREAK or DT_NOPREFIX);
  end;
end;

end.
