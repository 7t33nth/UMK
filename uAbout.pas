unit uAbout;

{ О программе и краткая справка }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TAboutForm = class(TForm)
    pnlTop: TPanel;
    imgLogo: TImage;
    lblTitle: TLabel;
    lblSub: TLabel;
    lblAuthor: TLabel;
    lblTeacher: TLabel;
    memHelp: TMemo;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
  end;

var
  AboutForm: TAboutForm;

implementation

uses uData;

{$R *.dfm}

procedure TAboutForm.FormCreate(Sender: TObject);
begin
  LoadPicture(imgLogo, 'logo96.bmp');
  lblAuthor.Caption := 'Автор: ' + APP_AUTHOR;
  lblTeacher.Caption := 'Преподаватель: ' + APP_TEACHER;
end;

end.
