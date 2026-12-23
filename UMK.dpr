program UMK;

{ Учебно-методический комплекс «Искусственный интеллект»,
  информатика, 11 класс }

uses
  Forms,
  Controls,
  uData in 'uData.pas',
  uLogin in 'uLogin.pas' {LoginForm},
  uMain in 'uMain.pas' {MainForm},
  uTheory in 'uTheory.pas' {TheoryForm},
  uTasks in 'uTasks.pas' {TasksForm},
  uTest in 'uTest.pas' {TestForm},
  uCross in 'uCross.pas' {CrossForm},
  uVideo in 'uVideo.pas' {VideoForm},
  uAbout in 'uAbout.pas' {AboutForm};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := 'УМК «Искусственный интеллект»';
  // Сначала пароль: без него остальные формы не создаются
  LoginForm := TLoginForm.Create(Application);
  if LoginForm.ShowModal = mrOk then
  begin
    Application.CreateForm(TMainForm, MainForm);
    Application.CreateForm(TTheoryForm, TheoryForm);
    Application.CreateForm(TTasksForm, TasksForm);
    Application.CreateForm(TTestForm, TestForm);
    Application.CreateForm(TCrossForm, CrossForm);
    Application.CreateForm(TVideoForm, VideoForm);
    Application.CreateForm(TAboutForm, AboutForm);
    Application.Run;
  end;
end.
