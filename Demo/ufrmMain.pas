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
    lblEmailId: TLabel;
    edtEmailId: TEdit;
    btnRetrieve: TButton;
    btnCancelEmail: TButton;
    lblScheduledAt: TLabel;
    edtScheduledAt: TEdit;
    btnUpdateEmail: TButton;
    lblAttachmentId: TLabel;
    edtAttachmentId: TEdit;
    btnListAttachments: TButton;
    btnGetAttachment: TButton;
    MemoLog: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btnRetrieveClick(Sender: TObject);
    procedure btnUpdateEmailClick(Sender: TObject);
    procedure btnCancelEmailClick(Sender: TObject);
    procedure btnListAttachmentsClick(Sender: TObject);
    procedure btnGetAttachmentClick(Sender: TObject);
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

procedure TfrmMain.btnRetrieveClick(Sender: TObject);
var
  Response: TEmailResponse;
begin
  EnsureClient;
  Response := FResend4d.EmailRetrieve(edtEmailId.Text);
  try
    AddLog(Format('Retrieved: %s | From: %s | Subject: %s | Last event: %s',
      [Response.Id, Response.From, Response.Subject, Response.LastEvent]));
  finally
    Response.Free;
  end;
end;

procedure TfrmMain.btnUpdateEmailClick(Sender: TObject);
var
  Response: TEmailResponse;
begin
  EnsureClient;
  Response := FResend4d.EmailUpdate(edtEmailId.Text, edtScheduledAt.Text);
  try
    AddLog('Email rescheduled: ' + Response.Id);
  finally
    Response.Free;
  end;
end;

procedure TfrmMain.btnCancelEmailClick(Sender: TObject);
var
  Response: TEmailResponse;
begin
  EnsureClient;
  Response := FResend4d.EmailCancel(edtEmailId.Text);
  try
    AddLog('Email cancelled: ' + Response.Id);
  finally
    Response.Free;
  end;
end;

procedure TfrmMain.btnListAttachmentsClick(Sender: TObject);
var
  Response: TAttachmentListResponse;
  I: Integer;
begin
  EnsureClient;
  Response := FResend4d.AttachmentList(edtEmailId.Text);
  try
    AddLog(Format('Attachments (%d) for email %s:', [Response.Data.Count, edtEmailId.Text]));
    for I := 0 to Response.Data.Count - 1 do
      AddLog(Format('  [%d] %s | %s | %d bytes',
        [I, Response.Data[I].Filename, Response.Data[I].ContentType, Response.Data[I].Size]));
  finally
    Response.Free;
  end;
end;

procedure TfrmMain.btnGetAttachmentClick(Sender: TObject);
var
  Response: TAttachmentResponse;
begin
  EnsureClient;
  Response := FResend4d.AttachmentRetrieve(edtEmailId.Text, edtAttachmentId.Text);
  try
    AddLog(Format('Attachment: %s | %s | %d bytes | %s',
      [Response.Id, Response.Filename, Response.Size, Response.DownloadUrl]));
  finally
    Response.Free;
  end;
end;

end.
