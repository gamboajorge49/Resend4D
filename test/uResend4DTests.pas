unit uResend4DTests;

interface

uses
  TestFramework, System.SysUtils, System.Generics.Collections, Resend4D,
  Resend4D.Types;

type
  TMockResendHttpClient = class(TInterfacedObject, IResendHttpClient)
  public
    LastMethod: string;
    LastResource: string;
    LastApiKey: string;
    LastBody: string;
    GetResponse: string;
    PostResponse: string;
    PatchResponse: string;

    function Get(const AResource, AApiKey: string): string;
    function Post(const AResource, AApiKey, AJsonBody: string): string;
    function Patch(const AResource, AApiKey, AJsonBody: string): string;
  end;

  TEmailMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesExpectedFields;
    procedure ToJsonOmitsTextWhenEmpty;
  end;

  TEmailResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TEmailListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TAttachmentResponseTests = class(TTestCase)
  published
    procedure ParsesAttachmentPayload;
  end;

  TAttachmentListResponseTests = class(TTestCase)
  published
    procedure ParsesAttachmentListPayload;
  end;

  TReceivedEmailResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TReceivedEmailListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TResendClientTests = class(TTestCase)
  private
    FEventLog: string;
    procedure ResetEventLog;
    procedure BeforeSendMail(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMail(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
    procedure BeforeSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
  published
    procedure EmailSendUsesPostAndParsesId;
    procedure BatchEmailSendParsesReturnedIds;
    procedure EmailSendFiresBeforeAndAfterEvents;
    procedure BatchEmailSendFiresBeforeAndAfterEventsPerEmail;
    procedure EmailRetrieveUsesGet;
    procedure EmailListBuildsQueryString;
    procedure EmailListRejectsInvalidPagination;
    procedure EmailListRejectsConflictingPagination;
    procedure EmailUpdateUsesPatch;
    procedure EmailCancelUsesPost;
    procedure AttachmentRetrieveUsesGet;
    procedure AttachmentListUsesGet;
    procedure ReceivedEmailRetrieveUsesGet;
    procedure ReceivedEmailListBuildsQueryString;
    procedure ReceivedAttachmentRetrieveUsesGet;
    procedure ReceivedAttachmentListUsesGet;
  end;

implementation

procedure RegisterTests;
begin
  RegisterTest(TEmailMessageTests.Suite);
  RegisterTest(TEmailResponseTests.Suite);
  RegisterTest(TEmailListResponseTests.Suite);
  RegisterTest(TAttachmentResponseTests.Suite);
  RegisterTest(TAttachmentListResponseTests.Suite);
  RegisterTest(TReceivedEmailResponseTests.Suite);
  RegisterTest(TReceivedEmailListResponseTests.Suite);
  RegisterTest(TResendClientTests.Suite);
end;

function TMockResendHttpClient.Get(const AResource, AApiKey: string): string;
begin
  LastMethod := 'GET';
  LastResource := AResource;
  LastApiKey := AApiKey;
  Result := GetResponse;
end;

function TMockResendHttpClient.Post(const AResource, AApiKey, AJsonBody: string): string;
begin
  LastMethod := 'POST';
  LastResource := AResource;
  LastApiKey := AApiKey;
  LastBody := AJsonBody;
  Result := PostResponse;
end;

function TMockResendHttpClient.Patch(const AResource, AApiKey, AJsonBody: string): string;
begin
  LastMethod := 'PATCH';
  LastResource := AResource;
  LastApiKey := AApiKey;
  LastBody := AJsonBody;
  Result := PatchResponse;
end;

procedure TResendClientTests.ResetEventLog;
begin
  FEventLog := '';
end;

procedure TResendClientTests.BeforeSendMail(Sender: TObject; AEmailMessage: TEmailMessage);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'before:' + AEmailMessage.Subject;
end;

procedure TResendClientTests.AfterSendMail(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'after:' + AEmailMessage.Subject + ':' + AEmailResponse.Id;
end;

procedure TResendClientTests.BeforeSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'before:' + AEmailMessage.Subject;
end;

procedure TResendClientTests.AfterSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'after:' + AEmailMessage.Subject + ':' + AEmailResponse.Id;
end;

procedure TEmailMessageTests.ToJsonIncludesExpectedFields;
var
  Message: TEmailMessage;
  Json: string;
begin
  Message := TEmailMessage.Create;
  try
    Message.From := 'Acme <onboarding@resend.dev>';
    Message.&To := ['user@example.com'];
    Message.Subject := 'Hello';
    Message.TextBody := 'Text body';
    Message.HtmlBody := '<strong>Hello</strong>';

    Json := Message.ToJson;

    Check(Pos('"from":"Acme <onboarding@resend.dev>"', Json) > 0);
    Check(Pos('"subject":"Hello"', Json) > 0);
    Check(Pos('"text":"Text body"', Json) > 0);
    Check(Pos('"html":"<strong>Hello</strong>"', Json) > 0);
    Check(Pos('"to":["user@example.com"]', Json) > 0);
  finally
    Message.Free;
  end;
end;

procedure TEmailMessageTests.ToJsonOmitsTextWhenEmpty;
var
  Message: TEmailMessage;
  Json: string;
begin
  Message := TEmailMessage.Create;
  try
    Message.From := 'Acme <onboarding@resend.dev>';
    Message.&To := ['user@example.com'];
    Message.Subject := 'Hello';
    Message.HtmlBody := '<strong>Hello</strong>';

    Json := Message.ToJson;

    Check(Pos('"text":', Json) = 0);
  finally
    Message.Free;
  end;
end;

procedure TEmailResponseTests.ParsesRetrievePayload;
var
  Response: TEmailResponse;
begin
  Response := TEmailResponse.CreateFromJson(
    '{' +
    '"object":"email",' +
    '"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c",' +
    '"to":["delivered@resend.dev"],' +
    '"from":"Acme <onboarding@resend.dev>",' +
    '"created_at":"2026-04-03T22:13:42.674981+00:00",' +
    '"subject":"Hello World",' +
    '"html":"Congrats",' +
    '"text":null,' +
    '"bcc":[],' +
    '"cc":[],' +
    '"reply_to":[],' +
    '"last_event":"delivered",' +
    '"scheduled_at":null,' +
    '"tags":[{"name":"category","value":"confirm_email"}]' +
    '}');
  try
    CheckEquals('email', Response.ObjectType);
    CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Response.Id);
    CheckEquals('Acme <onboarding@resend.dev>', Response.From);
    CheckEquals('Hello World', Response.Subject);
    CheckEquals(1, Length(Response.&To));
    CheckEquals('delivered@resend.dev', Response.&To[0]);
    CheckEquals(1, Response.Tags.Count);
  finally
    Response.Free;
  end;
end;

procedure TEmailListResponseTests.ParsesListPayload;
var
  Response: TEmailListResponse;
begin
  Response := TEmailListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c",' +
      '"to":["delivered@resend.dev"],' +
      '"from":"Acme <onboarding@resend.dev>",' +
      '"created_at":"2026-04-03T22:13:42.674981+00:00",' +
      '"subject":"Hello World",' +
      '"bcc":null,' +
      '"cc":null,' +
      '"reply_to":null,' +
      '"last_event":"delivered",' +
      '"scheduled_at":null' +
    '}]' +
    '}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Response.Data[0].Id);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EmailSendUsesPostAndParsesId;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Message: TEmailMessage;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Message := TEmailMessage.Create;
  try
    Http.PostResponse := '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';
    Message.From := 'Acme <onboarding@resend.dev>';
    Message.&To := ['user@example.com'];
    Message.Subject := 'Hello';
    Message.HtmlBody := '<strong>Hello</strong>';

    Response := Client.EmailSend(Message);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/emails', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Message.Free;
  end;
end;

procedure TResendClientTests.BatchEmailSendParsesReturnedIds;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Messages: TArray<TEmailMessage>;
  Response: TObjectList<TEmailResponse>;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  SetLength(Messages, 2);
  Messages[0] := TEmailMessage.Create;
  Messages[1] := TEmailMessage.Create;
  try
    Http.PostResponse :=
      '{"data":[{"id":"ae2014de-c168-4c61-8267-70d2662a1ce1"},{"id":"faccb7a5-8a28-4e9a-ac64-8da1cc3bc1cb"}]}';
    Messages[0].From := 'Acme <onboarding@resend.dev>';
    Messages[0].&To := ['user1@example.com'];
    Messages[0].Subject := 'One';
    Messages[0].HtmlBody := '<strong>One</strong>';
    Messages[1].From := 'Acme <onboarding@resend.dev>';
    Messages[1].&To := ['user2@example.com'];
    Messages[1].Subject := 'Two';
    Messages[1].HtmlBody := '<strong>Two</strong>';

    Response := Client.BatchEmailSend(Messages);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/emails/batch', Http.LastResource);
      CheckEquals(2, Response.Count);
      CheckEquals('ae2014de-c168-4c61-8267-70d2662a1ce1', Response[0].Id);
      CheckEquals('faccb7a5-8a28-4e9a-ac64-8da1cc3bc1cb', Response[1].Id);
    finally
      Response.Free;
    end;
  finally
    Messages[0].Free;
    Messages[1].Free;
  end;
end;

procedure TResendClientTests.EmailSendFiresBeforeAndAfterEvents;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Message: TEmailMessage;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Message := TEmailMessage.Create;
  try
    ResetEventLog;
    Http.PostResponse := '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';
    Message.From := 'Acme <onboarding@resend.dev>';
    Message.&To := ['user@example.com'];
    Message.Subject := 'Hello';
    Message.HtmlBody := '<strong>Hello</strong>';

    Client.OnBeforeSendMail := BeforeSendMail;
    Client.OnAfterSendMail := AfterSendMail;

    Response := Client.EmailSend(Message);
    try
      CheckEquals('before:Hello|after:Hello:49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', FEventLog);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Message.Free;
  end;
end;

procedure TResendClientTests.BatchEmailSendFiresBeforeAndAfterEventsPerEmail;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Messages: TArray<TEmailMessage>;
  Response: TObjectList<TEmailResponse>;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  SetLength(Messages, 2);
  Messages[0] := TEmailMessage.Create;
  Messages[1] := TEmailMessage.Create;
  try
    ResetEventLog;
    Http.PostResponse :=
      '{"data":[{"id":"ae2014de-c168-4c61-8267-70d2662a1ce1"},{"id":"faccb7a5-8a28-4e9a-ac64-8da1cc3bc1cb"}]}';
    Messages[0].From := 'Acme <onboarding@resend.dev>';
    Messages[0].&To := ['user1@example.com'];
    Messages[0].Subject := 'One';
    Messages[0].HtmlBody := '<strong>One</strong>';
    Messages[1].From := 'Acme <onboarding@resend.dev>';
    Messages[1].&To := ['user2@example.com'];
    Messages[1].Subject := 'Two';
    Messages[1].HtmlBody := '<strong>Two</strong>';

    Client.OnBeforeSendMailBatch := BeforeSendMailBatch;
    Client.OnAfterSendMailBatch := AfterSendMailBatch;

    Response := Client.BatchEmailSend(Messages);
    try
      CheckEquals('before:One|before:Two|after:One:ae2014de-c168-4c61-8267-70d2662a1ce1|after:Two:faccb7a5-8a28-4e9a-ac64-8da1cc3bc1cb', FEventLog);
      CheckEquals(2, Response.Count);
    finally
      Response.Free;
    end;
  finally
    Messages[0].Free;
    Messages[1].Free;
  end;
end;

procedure TResendClientTests.EmailRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse :=
    '{"object":"email","id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c","to":["delivered@resend.dev"],"from":"Acme <onboarding@resend.dev>","created_at":"2026-04-03T22:13:42.674981+00:00","subject":"Hello World","html":"Congrats","text":null,"bcc":[],"cc":[],"reply_to":[],"last_event":"delivered","scheduled_at":null,"tags":[]}';

  Response := Client.EmailRetrieve('4ef9a417-02e9-4d39-ad75-9611e0fcc33c');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/emails/4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Response.Id);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EmailListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.EmailList(10, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/emails?limit=10&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EmailListRejectsInvalidPagination;
var
  Client: TResendClient;
begin
  Client := TResendClient.Create('re_test');
  try
    try
      Client.EmailList(101);
      Fail('Expected exception for invalid limit');
    except
      on E: Exception do
        Check(Pos('limit', LowerCase(E.Message)) > 0);
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.EmailListRejectsConflictingPagination;
var
  Client: TResendClient;
begin
  Client := TResendClient.Create('re_test');
  try
    try
      Client.EmailList(10, 'after-id', 'before-id');
      Fail('Expected exception for conflicting pagination');
    except
      on E: Exception do
        Check(Pos('after', LowerCase(E.Message)) > 0);
    end;
  finally
    Client.Free;
  end;
end;

procedure TAttachmentResponseTests.ParsesAttachmentPayload;
var
  Response: TAttachmentResponse;
begin
  Response := TAttachmentResponse.CreateFromJson(
    '{' +
    '"object":"attachment",' +
    '"id":"2a0c9ce0-3112-4728-976e-47ddcd16a318",' +
    '"filename":"avatar.png",' +
    '"size":4096,' +
    '"content_type":"image/png",' +
    '"content_disposition":"inline",' +
    '"content_id":"img001",' +
    '"download_url":"https://outbound-cdn.resend.com/example",' +
    '"expires_at":"2026-10-17T14:29:41.521Z"' +
    '}');
  try
    CheckEquals('attachment', Response.ObjectType);
    CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Id);
    CheckEquals('avatar.png', Response.Filename);
    CheckEquals(4096, Response.Size);
    CheckEquals('image/png', Response.ContentType);
    CheckEquals('inline', Response.ContentDisposition);
    CheckEquals('img001', Response.ContentId);
    CheckEquals('https://outbound-cdn.resend.com/example', Response.DownloadUrl);
    CheckEquals('2026-10-17T14:29:41.521Z', Response.ExpiresAt);
  finally
    Response.Free;
  end;
end;

procedure TAttachmentListResponseTests.ParsesAttachmentListPayload;
var
  Response: TAttachmentListResponse;
begin
  Response := TAttachmentListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"object":"attachment",' +
      '"id":"2a0c9ce0-3112-4728-976e-47ddcd16a318",' +
      '"filename":"avatar.png",' +
      '"size":4096,' +
      '"content_type":"image/png",' +
      '"content_disposition":"inline",' +
      '"content_id":"img001",' +
      '"download_url":"https://outbound-cdn.resend.com/example",' +
      '"expires_at":"2026-10-17T14:29:41.521Z"' +
    '}]' +
    '}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Data[0].Id);
    CheckEquals('avatar.png', Response.Data[0].Filename);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EmailUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PatchResponse := '{"object":"email","id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';

    Response := Client.EmailUpdate('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', '2026-08-05T11:52:01.858Z');
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/emails/49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
      Check(Pos('"scheduled_at"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.EmailCancelUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse := '{"object":"email","id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';

    Response := Client.EmailCancel('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/emails/49a3999c-0ce1-4ea6-ab68-afcd6dc2e794/cancel', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AttachmentRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAttachmentResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"attachment","id":"2a0c9ce0-3112-4728-976e-47ddcd16a318","filename":"avatar.png",' +
      '"size":4096,"content_type":"image/png","content_disposition":"inline","content_id":"img001",' +
      '"download_url":"https://outbound-cdn.resend.com/example","expires_at":"2026-10-17T14:29:41.521Z"}';

    Response := Client.AttachmentRetrieve(
      '4ef9a417-02e9-4d39-ad75-9611e0fcc33c',
      '2a0c9ce0-3112-4728-976e-47ddcd16a318');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/emails/4ef9a417-02e9-4d39-ad75-9611e0fcc33c/attachments/2a0c9ce0-3112-4728-976e-47ddcd16a318', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Id);
      CheckEquals('avatar.png', Response.Filename);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AttachmentListUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAttachmentListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"list","has_more":false,"data":[' +
      '{"object":"attachment","id":"2a0c9ce0-3112-4728-976e-47ddcd16a318","filename":"avatar.png",' +
      '"size":4096,"content_type":"image/png","content_disposition":"inline","content_id":"img001",' +
      '"download_url":"https://outbound-cdn.resend.com/example","expires_at":"2026-10-17T14:29:41.521Z"}' +
      ']}';

    Response := Client.AttachmentList('4ef9a417-02e9-4d39-ad75-9611e0fcc33c');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/emails/4ef9a417-02e9-4d39-ad75-9611e0fcc33c/attachments', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals(1, Response.Data.Count);
      CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Data[0].Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TReceivedEmailResponseTests.ParsesRetrievePayload;
var
  Response: TReceivedEmailResponse;
begin
  Response := TReceivedEmailResponse.CreateFromJson(
    '{' +
    '"object":"email",' +
    '"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c",' +
    '"to":["delivered@resend.dev"],' +
    '"from":"onboarding@resend.dev",' +
    '"created_at":"2026-04-03T22:13:42.674Z",' +
    '"subject":"Hello World",' +
    '"html":"Congrats!",' +
    '"html_format":"data_uri",' +
    '"text":null,' +
    '"headers":{"from":"Acme <onboarding@resend.dev>","mime-version":"1.0"},' +
    '"bcc":[],' +
    '"cc":[],' +
    '"reply_to":[],' +
    '"received_for":["forwarded@example.com"],' +
    '"message_id":"<111-222-333@email.example.com>",' +
    '"raw":{' +
      '"download_url":"https://example.resend.com/receiving/raw/054da427",' +
      '"expires_at":"2026-04-03T23:13:42.674Z"' +
    '},' +
    '"attachments":[{' +
      '"id":"2a0c9ce0-3112-4728-976e-47ddcd16a318",' +
      '"filename":"avatar.png",' +
      '"content_type":"image/png",' +
      '"content_disposition":"inline",' +
      '"content_id":"img001",' +
      '"size":4096' +
    '}]' +
    '}');
  try
    CheckEquals('email', Response.ObjectType);
    CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Response.Id);
    CheckEquals('onboarding@resend.dev', Response.From);
    CheckEquals('Hello World', Response.Subject);
    CheckEquals('data_uri', Response.HtmlFormat);
    CheckEquals('<111-222-333@email.example.com>', Response.MessageId);
    CheckEquals(1, Length(Response.&To));
    CheckEquals('delivered@resend.dev', Response.&To[0]);
    CheckEquals(1, Length(Response.ReceivedFor));
    CheckEquals('forwarded@example.com', Response.ReceivedFor[0]);
    Check(Response.Headers.ContainsKey('mime-version'));
    CheckNotNull(Response.Raw);
    CheckEquals('https://example.resend.com/receiving/raw/054da427', Response.Raw.DownloadUrl);
    CheckEquals('2026-04-03T23:13:42.674Z', Response.Raw.ExpiresAt);
    CheckEquals(1, Response.Attachments.Count);
    CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Attachments[0].Id);
    CheckEquals('avatar.png', Response.Attachments[0].Filename);
  finally
    Response.Free;
  end;
end;

procedure TReceivedEmailListResponseTests.ParsesListPayload;
var
  Response: TReceivedEmailListResponse;
begin
  Response := TReceivedEmailListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":true,' +
    '"data":[{' +
      '"id":"a39999a6-88e3-48b1-888b-beaabcde1b33",' +
      '"to":["recipient@example.com"],' +
      '"from":"sender@example.com",' +
      '"created_at":"2026-10-09T14:37:40.951Z",' +
      '"subject":"Hello World",' +
      '"bcc":[],' +
      '"cc":[],' +
      '"reply_to":[],' +
      '"message_id":"<111-222-333@email.example.com>",' +
      '"attachments":[{' +
        '"id":"47e999c7-c89c-4999-bf32-aaaaa1c3ff21",' +
        '"filename":"example.txt",' +
        '"content_type":"text/plain",' +
        '"content_id":null,' +
        '"content_disposition":"attachment",' +
        '"size":13' +
      '}]' +
    '}]' +
    '}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(True, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('a39999a6-88e3-48b1-888b-beaabcde1b33', Response.Data[0].Id);
    CheckEquals('<111-222-333@email.example.com>', Response.Data[0].MessageId);
    CheckEquals(1, Response.Data[0].Attachments.Count);
    CheckEquals('47e999c7-c89c-4999-bf32-aaaaa1c3ff21', Response.Data[0].Attachments[0].Id);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.ReceivedEmailRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TReceivedEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"email","id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c",' +
      '"to":["delivered@resend.dev"],"from":"onboarding@resend.dev",' +
      '"created_at":"2026-04-03T22:13:42.674Z","subject":"Hello World",' +
      '"html":"Congrats!","html_format":"data_uri","text":null,' +
      '"headers":{},"bcc":[],"cc":[],"reply_to":[],' +
      '"received_for":[],"message_id":"<111@example.com>","raw":null,"attachments":[]}';

    Response := Client.ReceivedEmailRetrieve('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', 'cid');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/emails/receiving/4ef9a417-02e9-4d39-ad75-9611e0fcc33c?html_format=cid', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.ReceivedEmailListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TReceivedEmailListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.ReceivedEmailList(10, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/emails/receiving?limit=10&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.ReceivedAttachmentRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAttachmentResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"attachment","id":"2a0c9ce0-3112-4728-976e-47ddcd16a318","filename":"avatar.png",' +
      '"size":4096,"content_type":"image/png","content_disposition":"inline","content_id":"img001",' +
      '"download_url":"https://inbound-cdn.resend.com/example","expires_at":"2026-10-17T14:29:41.521Z"}';

    Response := Client.ReceivedAttachmentRetrieve(
      '4ef9a417-02e9-4d39-ad75-9611e0fcc33c',
      '2a0c9ce0-3112-4728-976e-47ddcd16a318');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/emails/receiving/4ef9a417-02e9-4d39-ad75-9611e0fcc33c/attachments/2a0c9ce0-3112-4728-976e-47ddcd16a318', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Id);
      CheckEquals('avatar.png', Response.Filename);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.ReceivedAttachmentListUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAttachmentListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"list","has_more":false,"data":[' +
      '{"object":"attachment","id":"2a0c9ce0-3112-4728-976e-47ddcd16a318","filename":"avatar.png",' +
      '"size":4096,"content_type":"image/png","content_disposition":"inline","content_id":"img001",' +
      '"download_url":"https://inbound-cdn.resend.com/example","expires_at":"2026-10-17T14:29:41.521Z"}' +
      ']}';

    Response := Client.ReceivedAttachmentList('4ef9a417-02e9-4d39-ad75-9611e0fcc33c');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/emails/receiving/4ef9a417-02e9-4d39-ad75-9611e0fcc33c/attachments', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals(1, Response.Data.Count);
      CheckEquals('2a0c9ce0-3112-4728-976e-47ddcd16a318', Response.Data[0].Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

initialization
  RegisterTests;

end.
