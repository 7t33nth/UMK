unit uMain;

{ Главная форма: меню, содержание раздела с результатами, фоновая музыка }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Grids, Menus, MPlayer
  {$IFDEF VER150}, XPMan{$ENDIF};   // Delphi 7: современный вид кнопок

type
  TMainForm = class(TForm)
    pnlSide: TPanel;
    imgLogo: TImage;
    lblSide1: TLabel;
    lblSide2: TLabel;
    lblNavTheory: TLabel;
    lblNavTasks: TLabel;
    lblNavVideo: TLabel;
    lblNavTest: TLabel;
    lblNavCross: TLabel;
    lblNavAbout: TLabel;
    lblNavExit: TLabel;
    lblUser: TLabel;
    imgBanner: TImage;
    lblContents: TLabel;
    gridContents: TStringGrid;
    cbMusic: TCheckBox;
    lblHint: TLabel;
    btnStart: TButton;
    mpMusic: TMediaPlayer;
    MainMenu1: TMainMenu;
    miBook: TMenuItem;
    miTheory: TMenuItem;
    miPara1: TMenuItem;
    miPara2: TMenuItem;
    miPara3: TMenuItem;
    miPara4: TMenuItem;
    miPara5: TMenuItem;
    miPara6: TMenuItem;
    miTasks: TMenuItem;
    miVideo: TMenuItem;
    miLine: TMenuItem;
    miExit: TMenuItem;
    miCheck: TMenuItem;
    miTest: TMenuItem;
    miCross: TMenuItem;
    miOptions: TMenuItem;
    miMusic: TMenuItem;
    miHelp: TMenuItem;
    miAbout: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NavClick(Sender: TObject);
    procedure NavEnter(Sender: TObject);
    procedure NavLeave(Sender: TObject);
    procedure miParaClick(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure gridContentsDblClick(Sender: TObject);
    procedure gridContentsDrawCell(Sender: TObject; ACol, ARow: Integer;
      ARect: TRect; State: TGridDrawState);
    procedure cbMusicClick(Sender: TObject);
    procedure miMusicClick(Sender: TObject);
    procedure mpMusicNotify(Sender: TObject);
  private
    FMusicOpened: Boolean;    // файл с музыкой открыт
    FMusicPlaying: Boolean;   // музыка должна звучать
    procedure OpenSection(Section: Integer);
    procedure ShowResults;
  public
    procedure PlayMusic;
    procedure PauseMusic;
  end;

var
  MainForm: TMainForm;

implementation

uses uData, uTheory, uTasks, uVideo, uTest, uCross, uAbout;

{$R *.dfm}

const
  // Разделы учебника, совпадают со свойством Tag пунктов меню
  SEC_THEORY = 1;
  SEC_TASKS  = 2;
  SEC_VIDEO  = 3;
  SEC_TEST   = 4;
  SEC_CROSS  = 5;
  SEC_ABOUT  = 6;
  SEC_EXIT   = 7;

procedure TMainForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  LoadPicture(imgLogo, 'logo64.bmp');
  LoadPicture(imgBanner, 'banner.bmp');
  lblUser.Caption := 'Ученик: ' + UserName;

  gridContents.ColWidths[1] := Dpi(190);
  gridContents.ColWidths[0] := gridContents.ClientWidth - Dpi(190) - 2;
  gridContents.Cells[0, 0] := 'Раздел';
  gridContents.Cells[1, 0] := 'Результат';
  for i := 1 to PARA_COUNT do
    gridContents.Cells[0, i] := miTheory.Items[i - 1].Caption;
  gridContents.Cells[0, 7] := 'Задания к параграфам';
  gridContents.Cells[0, 8] := 'Тест';
  gridContents.Cells[0, 9] := 'Кроссворд';
  gridContents.Row := 1;
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  ShowResults;
  PlayMusic;
end;

{ Открывает раздел в отдельном окне, после закрытия обновляет результаты }
procedure TMainForm.OpenSection(Section: Integer);
begin
  case Section of
    SEC_THEORY: TheoryForm.OpenPara(TheoryForm.Para);
    SEC_TASKS:  TasksForm.OpenTask(TasksForm.pcTasks.ActivePageIndex + 1);
    SEC_VIDEO:  VideoForm.OpenVideo(1);
    SEC_TEST:   TestForm.ShowModal;
    SEC_CROSS:  CrossForm.ShowModal;
    SEC_ABOUT:  AboutForm.ShowModal;
    SEC_EXIT:   Close;
  end;
  ShowResults;
end;

procedure TMainForm.ShowResults;
var
  i, Done: Integer;
begin
  for i := 1 to PARA_COUNT do
    if ParaDone[i] then
      gridContents.Cells[1, i] := 'изучен'
    else
      gridContents.Cells[1, i] := '';

  Done := 0;
  for i := 1 to TASK_COUNT do
    if TaskDone[i] then Inc(Done);
  gridContents.Cells[1, 7] := Format('решено %d из %d', [Done, TASK_COUNT]);

  if TestPercent >= 0 then
    gridContents.Cells[1, 8] := Format('%d%%, балл %d',
      [TestPercent, PercentToMark(TestPercent)])
  else
    gridContents.Cells[1, 8] := 'не пройден';

  if CrossPercent >= 0 then
    gridContents.Cells[1, 9] := Format('отгадано %d%%', [CrossPercent])
  else
    gridContents.Cells[1, 9] := 'не решён';
end;

procedure TMainForm.NavClick(Sender: TObject);
begin
  OpenSection((Sender as TComponent).Tag);
end;

procedure TMainForm.NavEnter(Sender: TObject);
begin
  (Sender as TLabel).Color := clDeepHi;
end;

procedure TMainForm.NavLeave(Sender: TObject);
begin
  (Sender as TLabel).Color := clDeep;
end;

procedure TMainForm.miParaClick(Sender: TObject);
begin
  TheoryForm.OpenPara((Sender as TMenuItem).Tag);
  ShowResults;
end;

procedure TMainForm.btnStartClick(Sender: TObject);
begin
  OpenSection(SEC_THEORY);
end;

procedure TMainForm.gridContentsDblClick(Sender: TObject);
begin
  case gridContents.Row of
    1..PARA_COUNT:
      begin
        TheoryForm.OpenPara(gridContents.Row);
        ShowResults;
      end;
    7: OpenSection(SEC_TASKS);
    8: OpenSection(SEC_TEST);
    9: OpenSection(SEC_CROSS);
  end;
end;

procedure TMainForm.gridContentsDrawCell(Sender: TObject; ACol, ARow: Integer;
  ARect: TRect; State: TGridDrawState);
begin
  DrawTableCell(gridContents, ACol, ARow, ARect, 0);
end;

{ Музыка }

procedure TMainForm.PlayMusic;
begin
  if not cbMusic.Checked then Exit;
  try
    if not FMusicOpened then
    begin
      mpMusic.FileName := ContentPath('audio\music.mp3');
      mpMusic.Open;
      FMusicOpened := True;
    end;
    FMusicPlaying := True;
    mpMusic.Play;
  except
    // Нет звуковой карты или файла: учебник работает без музыки
    cbMusic.Checked := False;
  end;
end;

procedure TMainForm.PauseMusic;
begin
  FMusicPlaying := False;
  if FMusicOpened then
  try
    mpMusic.Stop;
  except
    FMusicOpened := False;
  end;
end;

{ Мелодия закончилась - начинаем сначала }
procedure TMainForm.mpMusicNotify(Sender: TObject);
begin
  if FMusicPlaying and (mpMusic.NotifyValue = nvSuccessful) then
  begin
    mpMusic.Rewind;
    mpMusic.Play;
  end;
end;

procedure TMainForm.cbMusicClick(Sender: TObject);
begin
  miMusic.Checked := cbMusic.Checked;
  if cbMusic.Checked then
    PlayMusic
  else
    PauseMusic;
end;

procedure TMainForm.miMusicClick(Sender: TObject);
begin
  cbMusic.Checked := not cbMusic.Checked;
end;

end.
