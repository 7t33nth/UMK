unit uVideo;

{ Видеоматериалы: ролики к параграфам 4 и 5, компонент TMediaPlayer }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, MPlayer, ShellAPI;

type
  TVideoForm = class(TForm)
    lbVideos: TListBox;
    pnlScreen: TPanel;
    tbPos: TTrackBar;
    btnPlay: TButton;
    btnStop: TButton;
    btnExternal: TButton;
    btnClose: TButton;
    lblTime: TLabel;
    mpVideo: TMediaPlayer;
    tmVideo: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lbVideosClick(Sender: TObject);
    procedure lbVideosDrawItem(Control: TWinControl; Index: Integer;
      ARect: TRect; State: TOwnerDrawState);
    procedure btnPlayClick(Sender: TObject);
    procedure btnStopClick(Sender: TObject);
    procedure btnExternalClick(Sender: TObject);
    procedure tbPosChange(Sender: TObject);
    procedure tmVideoTimer(Sender: TObject);
  private
    FOpened: Boolean;         // файл открыт
    FPlaying: Boolean;
    FMoving: Boolean;         // ползунок двигает таймер, а не ученик
    procedure OpenFile;
    procedure CloseFile;
    procedure SetPlaying(Value: Boolean);
    function VideoPath: string;
  public
    procedure OpenVideo(Number: Integer);
  end;

var
  VideoForm: TVideoForm;

implementation

uses Math, uData, uMain;

{$R *.dfm}

const
  TITLES: array[0..1] of string = (
    '§4. Как работает искусственный нейрон',
    '§5. Как учится нейронная сеть');
  FILES: array[0..1] of string = ('neuron.wmv', 'training.wmv');

procedure TVideoForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  // Паскаль сообщает об ошибках дробных вычислений исключением, а видеокодеки
  // на это не рассчитаны и роняют программу. Отключаем такие исключения.
  SetExceptionMask([exInvalidOp, exDenormalized, exZeroDivide, exOverflow,
    exUnderflow, exPrecision]);
  lbVideos.ItemHeight := Dpi(72);
  for i := 0 to High(TITLES) do
    lbVideos.Items.Add(TITLES[i]);
  mpVideo.Display := pnlScreen;
end;

procedure TVideoForm.OpenVideo(Number: Integer);
begin
  lbVideos.ItemIndex := Number - 1;
  ShowModal;
end;

procedure TVideoForm.FormShow(Sender: TObject);
begin
  MainForm.PauseMusic;
  OpenFile;
end;

procedure TVideoForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CloseFile;
  MainForm.PlayMusic;
end;

function TVideoForm.VideoPath: string;
begin
  Result := ContentPath('video\' + FILES[lbVideos.ItemIndex]);
end;

procedure TVideoForm.OpenFile;
begin
  CloseFile;
  try
    mpVideo.FileName := VideoPath;
    mpVideo.Open;
    mpVideo.TimeFormat := tfMilliseconds;
    mpVideo.DisplayRect := Rect(0, 0, pnlScreen.Width, pnlScreen.Height);
    FOpened := True;
    FMoving := True;
    tbPos.Max := mpVideo.Length;
    tbPos.PageSize := tbPos.Max div 20;
    tbPos.Position := 0;
    FMoving := False;
    tmVideoTimer(nil);
  except
    on E: Exception do
      lblTime.Caption := 'Видео не открылось (' + E.Message +
        '). Нажмите «Открыть в проигрывателе».';
  end;
end;

procedure TVideoForm.CloseFile;
begin
  SetPlaying(False);
  if FOpened then mpVideo.Close;
  FOpened := False;
end;

procedure TVideoForm.SetPlaying(Value: Boolean);
begin
  FPlaying := Value;
  tmVideo.Enabled := Value;
  if Value then
    btnPlay.Caption := 'Пауза'
  else
    btnPlay.Caption := 'Смотреть';
end;

procedure TVideoForm.btnPlayClick(Sender: TObject);
begin
  if not FOpened then Exit;
  if FPlaying then
    mpVideo.PauseOnly
  else if mpVideo.Mode = mpPaused then
    mpVideo.Resume
  else
  begin
    if mpVideo.Position >= mpVideo.Length then mpVideo.Rewind;
    mpVideo.Play;
  end;
  SetPlaying(not FPlaying);
end;

procedure TVideoForm.btnStopClick(Sender: TObject);
begin
  if not FOpened then Exit;
  mpVideo.Stop;
  mpVideo.Rewind;
  SetPlaying(False);
  tmVideoTimer(nil);
end;

{ Таймер двигает ползунок и показывает время }
procedure TVideoForm.tmVideoTimer(Sender: TObject);

  function TimeText(Ms: Integer): string;
  begin
    Result := Format('%d:%.2d', [Ms div 60000, Ms div 1000 mod 60]);
  end;

begin
  if not FOpened then Exit;
  FMoving := True;
  tbPos.Position := mpVideo.Position;
  FMoving := False;
  lblTime.Caption := TimeText(mpVideo.Position) + ' / ' +
    TimeText(mpVideo.Length);
  if FPlaying and (mpVideo.Mode = mpStopped) then SetPlaying(False);
end;

{ Ученик передвинул ползунок }
procedure TVideoForm.tbPosChange(Sender: TObject);
begin
  if FMoving or not FOpened then Exit;
  try
    mpVideo.Position := tbPos.Position;
    if FPlaying then mpVideo.Play;
  except
    on EMCIDeviceError do     // кодек не умеет перематывать:
      tmVideoTimer(nil);      // ползунок вернётся на место
  end;
end;

procedure TVideoForm.btnExternalClick(Sender: TObject);
begin
  if FPlaying then btnPlayClick(nil);
  ShellExecute(Handle, 'open', PChar(VideoPath), nil, nil, SW_SHOWNORMAL);
end;

procedure TVideoForm.lbVideosClick(Sender: TObject);
begin
  OpenFile;
end;

procedure TVideoForm.lbVideosDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  S: string;
begin
  S := lbVideos.Items[Index];
  with lbVideos.Canvas do
  begin
    Brush.Color := clWhite;
    if odSelected in State then Brush.Color := clNote;
    FillRect(ARect);
    Font.Color := clInk;
    ARect := Rect(ARect.Left + Dpi(12), ARect.Top + Dpi(12),
      ARect.Right - Dpi(8), ARect.Bottom);
    DrawText(Handle, PChar(S), Length(S), ARect, DT_WORDBREAK or DT_NOPREFIX);
  end;
end;

end.
