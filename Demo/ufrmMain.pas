unit ufrmMain;

interface

uses
  System.Generics.Collections, System.IniFiles, Resend4D, Resend4D.Types,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls;

type
  TfrmMain = class(TForm)
    lblApiKey: TLabel;
    lblFrom: TLabel;
    lblSubject: TLabel;
    lblHtmlBody: TLabel;
    lblTo: TLabel;
    lblBatchTo1: TLabel;
    lblBatchTo2: TLabel;
    lblLog: TLabel;
    edtApiKey: TEdit;
    edtFrom: TEdit;
    edtSubject: TEdit;
    edtHtmlBody: TEdit;
    edtTo: TEdit;
    Button1: TButton;
    edtBatchTo1: TEdit;
    edtBatchTo2: TEdit;
    Button2: TButton;
    MemoLog: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    FResend4d: TResendClient;
    procedure AddLog(const AText: string);
    procedure LoadSettings;
    procedure SaveSettings;
    procedure EnsureClient;
    procedure BeforeSendMail(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMail(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
    procedure BeforeSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

procedure TfrmMain.Button1Click(Sender: TObject);
var
  EmailMessage: TEmailMessage;
  EmailResponse: TEmailResponse;
begin
  EnsureClient;
  EmailMessage := TEmailMessage.Create;
  try
    EmailMessage.From := edtFrom.Text;
    EmailMessage.&To := [edtTo.Text];
    EmailMessage.Subject := edtSubject.Text;
    EmailMessage.HtmlBody := edtHtmlBody.Text;

    EmailResponse := FResend4d.EmailSend(EmailMessage);
    try
      AddLog('Single email sent: ' + EmailResponse.Id);
    finally
      EmailResponse.Free;
    end;
  finally
    EmailMessage.Free;
  end;
end;

procedure TfrmMain.Button2Click(Sender: TObject);
var
  List: TObjectList<TEmailMessage>;
  EmailMessage: TEmailMessage;
  Responses: TObjectList<TEmailResponse>;
begin
  EnsureClient;
  List := TObjectList<TEmailMessage>.Create(True);
  try
    EmailMessage := TEmailMessage.Create;
    EmailMessage.From := edtFrom.Text;
    EmailMessage.&To := [edtBatchTo1.Text];
    EmailMessage.Subject := edtSubject.Text;
    EmailMessage.HtmlBody := edtHtmlBody.Text;

    List.Add(EmailMessage);

    EmailMessage := TEmailMessage.Create;
    EmailMessage.From := edtFrom.Text;
    EmailMessage.&To := [edtBatchTo2.Text];
    EmailMessage.Subject := edtSubject.Text;
    EmailMessage.HtmlBody := edtHtmlBody.Text;

    List.Add(EmailMessage);

    Responses := FResend4d.BatchEmailSend(List.ToArray);
    try
      AddLog(Format('Batch email sent: %d responses', [Responses.Count]));
    finally
      Responses.Free;
    end;
  finally
    FreeAndNil(List);
  end;
end;

procedure TfrmMain.AddLog(const AText: string);
begin
  MemoLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + ' - ' + AText);
end;

procedure TfrmMain.AfterSendMail(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
begin
  AddLog('After sending email "' + AEmailMessage.Subject + '": ' + AEmailResponse.Id);
end;

procedure TfrmMain.AfterSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
begin
  AddLog('After sending batch email "' + AEmailMessage.Subject + '": ' + AEmailResponse.Id);
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  LoadSettings;
  AddLog('Ready.');
end;

procedure TfrmMain.FormDestroy(Sender: TObject);
begin
  SaveSettings;
  FreeAndNil(FResend4d);
end;

procedure TfrmMain.LoadSettings;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Resend4DDemo.ini');
  try
    edtApiKey.Text   := Ini.ReadString('Settings', 'ApiKey',    '');
    edtFrom.Text     := Ini.ReadString('Settings', 'From',      '');
    edtSubject.Text  := Ini.ReadString('Settings', 'Subject',   '');
    edtHtmlBody.Text := Ini.ReadString('Settings', 'HtmlBody',  '');
    edtTo.Text       := Ini.ReadString('Settings', 'To',        '');
    edtBatchTo1.Text := Ini.ReadString('Settings', 'BatchTo1',  '');
    edtBatchTo2.Text := Ini.ReadString('Settings', 'BatchTo2',  '');
  finally
    Ini.Free;
  end;
end;

procedure TfrmMain.SaveSettings;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Resend4DDemo.ini');
  try
    Ini.WriteString('Settings', 'ApiKey',   edtApiKey.Text);
    Ini.WriteString('Settings', 'From',     edtFrom.Text);
    Ini.WriteString('Settings', 'Subject',  edtSubject.Text);
    Ini.WriteString('Settings', 'HtmlBody', edtHtmlBody.Text);
    Ini.WriteString('Settings', 'To',       edtTo.Text);
    Ini.WriteString('Settings', 'BatchTo1', edtBatchTo1.Text);
    Ini.WriteString('Settings', 'BatchTo2', edtBatchTo2.Text);
  finally
    Ini.Free;
  end;
end;

procedure TfrmMain.EnsureClient;
begin
  FreeAndNil(FResend4d);
  FResend4d := TResendClient.Create(edtApiKey.Text);
  FResend4d.OnBeforeSendMail := BeforeSendMail;
  FResend4d.OnAfterSendMail := AfterSendMail;
  FResend4d.OnBeforeSendMailBatch := BeforeSendMailBatch;
  FResend4d.OnAfterSendMailBatch := AfterSendMailBatch;
end;

procedure TfrmMain.BeforeSendMail(Sender: TObject; AEmailMessage: TEmailMessage);
begin
  AddLog('Before sending email "' + AEmailMessage.Subject + '"');
end;

procedure TfrmMain.BeforeSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage);
begin
  AddLog('Before sending batch email "' + AEmailMessage.Subject + '"');
end;

end.
