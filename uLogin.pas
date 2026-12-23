unit uLogin;

{ Вход в учебник: фамилия и пароль }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls;

type
  TLoginForm = class(TForm)
    pnlTop: TPanel;
    imgLogo: TImage;
    lblTitle: TLabel;
    lblSub: TLabel;
    lblName: TLabel;
    edName: TEdit;
    lblPass: TLabel;
    edPass: TEdit;
    cbShow: TCheckBox;
    lblError: TLabel;
    btnOk: TButton;
    btnExit: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure cbShowClick(Sender: TObject);
  end;

var
  LoginForm: TLoginForm;

implementation

uses uData;

{$R *.dfm}

procedure TLoginForm.FormCreate(Sender: TObject);
begin
  LoadPicture(imgLogo, 'logo96.bmp');
end;

procedure TLoginForm.FormShow(Sender: TObject);
begin
  edName.SetFocus;
end;

procedure TLoginForm.cbShowClick(Sender: TObject);
begin
  if cbShow.Checked then
    edPass.PasswordChar := #0
  else
    edPass.PasswordChar := '*';
end;

procedure TLoginForm.btnOkClick(Sender: TObject);
begin
  if Trim(edName.Text) = '' then
  begin
    lblError.Caption := 'Введите фамилию и имя.';
    edName.SetFocus;
  end
  else if edPass.Text <> APP_PASSWORD then
  begin
    lblError.Caption := 'Неверный пароль. Подсказка: год, когда появился ' +
      'термин «искусственный интеллект».';
    edPass.SetFocus;
    edPass.SelectAll;
  end
  else
  begin
    UserName := Trim(edName.Text);
    ModalResult := mrOk;
  end;
end;

end.
