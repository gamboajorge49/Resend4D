program Resend4DTests;

uses
  Vcl.Forms,
  GUITestRunner,
  uResend4DTests in 'uResend4DTests.pas',
  Resend4D in '..\src\Resend4D.pas',
  Resend4D.Types in '..\src\Resend4D.Types.pas';

begin
  Application.Initialize;
  TGUITestRunner.Create(Application);
  Application.Run;
end.
