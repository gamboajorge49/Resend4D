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
    DeleteResponse: string;

    function Get(const AResource, AApiKey: string): string;
    function Post(const AResource, AApiKey, AJsonBody: string): string;
    function Patch(const AResource, AApiKey, AJsonBody: string): string;
    function Delete(const AResource, AApiKey: string): string;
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

  TBroadcastMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesRequiredFields;
    procedure ToJsonIncludesSendWhenTrue;
    procedure ToJsonOmitsSendWhenFalse;
  end;

  TBroadcastResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TBroadcastListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TLogResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TLogListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TApiKeyCreateResponseTests = class(TTestCase)
  published
    procedure ParsesCreatePayload;
  end;

  TApiKeyListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TContactMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
    procedure ToJsonOmitsEmptyOptionalFields;
  end;

  TContactResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TContactListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TSegmentResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TSegmentListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TTemplateMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
    procedure ToJsonOmitsEmptyFields;
  end;

  TTemplateResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TTemplateListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TWebhookMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
    procedure ToJsonOmitsEmptyFields;
  end;

  TWebhookResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TWebhookListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TAutomationMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
    procedure ToJsonEmbedsStepsAndConnections;
  end;

  TAutomationResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TAutomationRunResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TEventMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesNameAndSchema;
  end;

  TEventSendMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
  end;

  TEventResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TEventListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TTopicMessageTests = class(TTestCase)
  published
    procedure ToJsonIncludesFields;
  end;

  TTopicResponseTests = class(TTestCase)
  published
    procedure ParsesRetrievePayload;
  end;

  TTopicListResponseTests = class(TTestCase)
  published
    procedure ParsesListPayload;
  end;

  TResendClientTests = class(TTestCase)
  private
    FEventLog: string;
    FLastRequestBody: string;
    FLastRequestSender: TObject;
    procedure ResetEventLog;
    procedure BeforeSendMail(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMail(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
    procedure BeforeSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage);
    procedure AfterSendMailBatch(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse);
    procedure BeforeRequest(Sender: TObject; const AMethod, AResource, ARequestBody: string);
    procedure AfterRequest(Sender: TObject; const AMethod, AResource, ARequestBody, AResponseBody: string);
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
    procedure BroadcastCreateUsesPost;
    procedure BroadcastRetrieveUsesGet;
    procedure BroadcastListBuildsQueryString;
    procedure BroadcastUpdateUsesPatch;
    procedure BroadcastSendUsesPost;
    procedure BroadcastDeleteUsesDelete;
    procedure LogRetrieveUsesGet;
    procedure LogListBuildsQueryString;
    procedure ApiKeyCreateUsesPost;
    procedure ApiKeyListUsesGet;
    procedure ApiKeyDeleteUsesDelete;
    procedure ContactCreateUsesPost;
    procedure ContactRetrieveUsesGet;
    procedure ContactListBuildsQueryString;
    procedure ContactUpdateUsesPatch;
    procedure ContactDeleteUsesDelete;
    procedure SegmentCreateUsesPost;
    procedure SegmentRetrieveUsesGet;
    procedure SegmentListBuildsQueryString;
    procedure SegmentDeleteUsesDelete;
    procedure SegmentContactListUsesGet;
    procedure TemplateCreateUsesPost;
    procedure TemplateRetrieveUsesGet;
    procedure TemplateListBuildsQueryString;
    procedure TemplateUpdateUsesPatch;
    procedure TemplateDeleteUsesDelete;
    procedure TemplateDuplicateUsesPost;
    procedure TemplatePublishUsesPost;
    procedure WebhookCreateUsesPost;
    procedure WebhookRetrieveUsesGet;
    procedure WebhookListBuildsQueryString;
    procedure WebhookUpdateUsesPatch;
    procedure WebhookDeleteUsesDelete;
    procedure AutomationCreateUsesPost;
    procedure AutomationRetrieveUsesGet;
    procedure AutomationListBuildsQueryString;
    procedure AutomationUpdateUsesPatch;
    procedure AutomationDeleteUsesDelete;
    procedure AutomationStopUsesPost;
    procedure AutomationRunRetrieveUsesGet;
    procedure AutomationRunListBuildsQueryString;
    procedure EventCreateUsesPost;
    procedure EventRetrieveUsesGet;
    procedure EventListBuildsQueryString;
    procedure EventUpdateUsesPatch;
    procedure EventDeleteUsesDelete;
    procedure EventSendUsesPost;
    procedure TopicCreateUsesPost;
    procedure TopicRetrieveUsesGet;
    procedure TopicListBuildsQueryString;
    procedure TopicUpdateUsesPatch;
    procedure TopicDeleteUsesDelete;
    procedure RequestEventsFireAroundGet;
    procedure RequestEventsFireAroundPostWithBody;
    procedure RequestEventsUseClientAsSender;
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
  RegisterTest(TBroadcastMessageTests.Suite);
  RegisterTest(TBroadcastResponseTests.Suite);
  RegisterTest(TBroadcastListResponseTests.Suite);
  RegisterTest(TLogResponseTests.Suite);
  RegisterTest(TLogListResponseTests.Suite);
  RegisterTest(TApiKeyCreateResponseTests.Suite);
  RegisterTest(TApiKeyListResponseTests.Suite);
  RegisterTest(TContactMessageTests.Suite);
  RegisterTest(TContactResponseTests.Suite);
  RegisterTest(TContactListResponseTests.Suite);
  RegisterTest(TSegmentResponseTests.Suite);
  RegisterTest(TSegmentListResponseTests.Suite);
  RegisterTest(TTemplateMessageTests.Suite);
  RegisterTest(TTemplateResponseTests.Suite);
  RegisterTest(TTemplateListResponseTests.Suite);
  RegisterTest(TWebhookMessageTests.Suite);
  RegisterTest(TWebhookResponseTests.Suite);
  RegisterTest(TWebhookListResponseTests.Suite);
  RegisterTest(TAutomationMessageTests.Suite);
  RegisterTest(TAutomationResponseTests.Suite);
  RegisterTest(TAutomationRunResponseTests.Suite);
  RegisterTest(TEventMessageTests.Suite);
  RegisterTest(TEventSendMessageTests.Suite);
  RegisterTest(TEventResponseTests.Suite);
  RegisterTest(TEventListResponseTests.Suite);
  RegisterTest(TTopicMessageTests.Suite);
  RegisterTest(TTopicResponseTests.Suite);
  RegisterTest(TTopicListResponseTests.Suite);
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

function TMockResendHttpClient.Delete(const AResource, AApiKey: string): string;
begin
  LastMethod := 'DELETE';
  LastResource := AResource;
  LastApiKey := AApiKey;
  Result := DeleteResponse;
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

procedure TResendClientTests.BeforeRequest(Sender: TObject; const AMethod, AResource, ARequestBody: string);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'before:' + AMethod + ':' + AResource;
  FLastRequestBody := ARequestBody;
  FLastRequestSender := Sender;
end;

procedure TResendClientTests.AfterRequest(Sender: TObject; const AMethod, AResource, ARequestBody, AResponseBody: string);
begin
  if FEventLog <> '' then
    FEventLog := FEventLog + '|';
  FEventLog := FEventLog + 'after:' + AMethod + ':' + AResource;
  FLastRequestSender := Sender;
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

procedure TBroadcastMessageTests.ToJsonIncludesRequiredFields;
var
  Msg: TBroadcastMessage;
  Json: string;
begin
  Msg := TBroadcastMessage.Create;
  try
    Msg.SegmentId := '78261eea-8f8b-4381-83c6-79fa7120f1cf';
    Msg.From := 'Acme <onboarding@resend.dev>';
    Msg.Subject := 'hello world';
    Msg.Html := '<p>Hello!</p>';
    Msg.ReplyTo := ['reply@example.com'];

    Json := Msg.ToJson;

    Check(Pos('"segment_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf"', Json) > 0);
    Check(Pos('"from":"Acme <onboarding@resend.dev>"', Json) > 0);
    Check(Pos('"subject":"hello world"', Json) > 0);
    Check(Pos('"html":"<p>Hello!</p>"', Json) > 0);
    Check(Pos('"reply_to"', Json) > 0);
    Check(Pos('"send"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TBroadcastMessageTests.ToJsonIncludesSendWhenTrue;
var
  Msg: TBroadcastMessage;
  Json: string;
begin
  Msg := TBroadcastMessage.Create;
  try
    Msg.SegmentId := '78261eea-8f8b-4381-83c6-79fa7120f1cf';
    Msg.From := 'Acme <onboarding@resend.dev>';
    Msg.Subject := 'hello world';
    Msg.Send := True;
    Msg.ScheduledAt := 'in 1 hour';

    Json := Msg.ToJson;

    Check(Pos('"send":true', Json) > 0);
    Check(Pos('"scheduled_at":"in 1 hour"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TBroadcastMessageTests.ToJsonOmitsSendWhenFalse;
var
  Msg: TBroadcastMessage;
  Json: string;
begin
  Msg := TBroadcastMessage.Create;
  try
    Msg.SegmentId := '78261eea-8f8b-4381-83c6-79fa7120f1cf';
    Msg.From := 'Acme <onboarding@resend.dev>';
    Msg.Subject := 'hello world';
    Msg.Send := False;

    Json := Msg.ToJson;

    Check(Pos('"send"', Json) = 0);
    Check(Pos('"scheduled_at"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TBroadcastResponseTests.ParsesRetrievePayload;
var
  Response: TBroadcastResponse;
begin
  Response := TBroadcastResponse.CreateFromJson(
    '{' +
    '"object":"broadcast",' +
    '"id":"559ac32e-9ef5-46fb-82a1-b76b840c0f7b",' +
    '"name":"Announcements",' +
    '"audience_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
    '"segment_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
    '"from":"Acme <onboarding@resend.dev>",' +
    '"subject":"hello world",' +
    '"reply_to":null,' +
    '"preview_text":"Check out our latest announcements",' +
    '"html":"<p>Hello!</p>",' +
    '"text":"Hello!",' +
    '"status":"draft",' +
    '"created_at":"2026-12-01 19:32:22.980+00",' +
    '"scheduled_at":null,' +
    '"sent_at":null,' +
    '"topic_id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e"' +
    '}');
  try
    CheckEquals('broadcast', Response.ObjectType);
    CheckEquals('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Response.Id);
    CheckEquals('Announcements', Response.Name);
    CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.SegmentId);
    CheckEquals('Acme <onboarding@resend.dev>', Response.From);
    CheckEquals('hello world', Response.Subject);
    CheckEquals('Check out our latest announcements', Response.PreviewText);
    CheckEquals('draft', Response.Status);
    CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.TopicId);
    CheckEquals(0, Length(Response.ReplyTo));
  finally
    Response.Free;
  end;
end;

procedure TBroadcastListResponseTests.ParsesListPayload;
var
  Response: TBroadcastListResponse;
begin
  Response := TBroadcastListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[' +
      '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794","name":"Announcements",' +
      '"audience_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"segment_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"status":"draft","created_at":"2026-11-01 15:13:31.723+00",' +
      '"scheduled_at":null,"sent_at":null},' +
      '{"id":"559ac32e-9ef5-46fb-82a1-b76b840c0f7b","name":"Black Friday",' +
      '"audience_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"segment_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"status":"sent","created_at":"2026-12-01 19:32:22.980+00",' +
      '"scheduled_at":"2026-12-02 19:32:22.980+00","sent_at":"2026-12-02 19:32:22.980+00"}' +
    ']}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(2, Response.Data.Count);
    CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Data[0].Id);
    CheckEquals('draft', Response.Data[0].Status);
    CheckEquals('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Response.Data[1].Id);
    CheckEquals('sent', Response.Data[1].Status);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.BroadcastCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TBroadcastMessage;
  Response: TBroadcastIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TBroadcastMessage.Create;
  try
    Http.PostResponse := '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';
    Msg.SegmentId := '78261eea-8f8b-4381-83c6-79fa7120f1cf';
    Msg.From := 'Acme <onboarding@resend.dev>';
    Msg.Subject := 'hello world';
    Msg.Html := '<p>Hello!</p>';

    Response := Client.BroadcastCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/broadcasts', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
      Check(Pos('"segment_id"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.BroadcastRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TBroadcastResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"broadcast","id":"559ac32e-9ef5-46fb-82a1-b76b840c0f7b",' +
      '"name":"Announcements","audience_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"segment_id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"from":"Acme <onboarding@resend.dev>","subject":"hello world",' +
      '"reply_to":null,"preview_text":"","html":"","text":"","status":"draft",' +
      '"created_at":"2026-12-01 19:32:22.980+00","scheduled_at":null,' +
      '"sent_at":null,"topic_id":null}';

    Response := Client.BroadcastRetrieve('559ac32e-9ef5-46fb-82a1-b76b840c0f7b');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/broadcasts/559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Response.Id);
      CheckEquals('draft', Response.Status);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.BroadcastListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TBroadcastListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.BroadcastList(5, '', 'before-id');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/broadcasts?limit=5&before=before-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.BroadcastUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TBroadcastMessage;
  Response: TBroadcastIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TBroadcastMessage.Create;
  try
    Http.PatchResponse := '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794"}';
    Msg.Html := '<p>Updated!</p>';

    Response := Client.BroadcastUpdate('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/broadcasts/49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
      Check(Pos('"html"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.BroadcastSendUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TBroadcastIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse := '{"id":"559ac32e-9ef5-46fb-82a1-b76b840c0f7b"}';

    Response := Client.BroadcastSend('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', 'in 1 min');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/broadcasts/559ac32e-9ef5-46fb-82a1-b76b840c0f7b/send', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Response.Id);
      Check(Pos('"scheduled_at"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.BroadcastDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TBroadcastDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"broadcast","id":"559ac32e-9ef5-46fb-82a1-b76b840c0f7b","deleted":true}';

    Response := Client.BroadcastDelete('559ac32e-9ef5-46fb-82a1-b76b840c0f7b');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/broadcasts/559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('559ac32e-9ef5-46fb-82a1-b76b840c0f7b', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TLogResponseTests.ParsesRetrievePayload;
var
  Response: TLogResponse;
begin
  Response := TLogResponse.CreateFromJson(
    '{' +
    '"object":"log",' +
    '"id":"37e4414c-5e25-4dbc-a071-43552a4bd53b",' +
    '"created_at":"2026-03-30 13:43:54.622865+00",' +
    '"endpoint":"/emails",' +
    '"method":"POST",' +
    '"response_status":200,' +
    '"user_agent":"resend-node:6.0.3",' +
    '"request_body":{"from":"Acme <onboarding@resend.dev>","subject":"Hello World"},' +
    '"response_body":{"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c"}' +
    '}');
  try
    CheckEquals('log', Response.ObjectType);
    CheckEquals('37e4414c-5e25-4dbc-a071-43552a4bd53b', Response.Id);
    CheckEquals('2026-03-30 13:43:54.622865+00', Response.CreatedAt);
    CheckEquals('/emails', Response.Endpoint);
    CheckEquals('POST', Response.Method);
    CheckEquals(200, Response.ResponseStatus);
    CheckEquals('resend-node:6.0.3', Response.UserAgent);
    CheckNotNull(Response.RequestBody);
    CheckNotNull(Response.ResponseBody);
    CheckEquals('4ef9a417-02e9-4d39-ad75-9611e0fcc33c',
      Response.ResponseBody.GetValue('id').Value);
  finally
    Response.Free;
  end;
end;

procedure TLogListResponseTests.ParsesListPayload;
var
  Response: TLogListResponse;
begin
  Response := TLogListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[' +
      '{"id":"37e4414c-5e25-4dbc-a071-43552a4bd53b",' +
      '"created_at":"2026-03-30 13:43:54.622865+00",' +
      '"endpoint":"/emails","method":"POST",' +
      '"response_status":200,"user_agent":"resend-node:6.0.3"},' +
      '{"id":"a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d",' +
      '"created_at":"2026-03-30 12:15:00.123456+00",' +
      '"endpoint":"/emails/4ef9a417-02e9-4d39-ad75-9611e0fcc33c","method":"GET",' +
      '"response_status":200,"user_agent":"curl/8.7.1"}' +
    ']}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(2, Response.Data.Count);
    CheckEquals('37e4414c-5e25-4dbc-a071-43552a4bd53b', Response.Data[0].Id);
    CheckEquals('POST', Response.Data[0].Method);
    CheckEquals(200, Response.Data[0].ResponseStatus);
    CheckEquals('a1b2c3d4-5e6f-7a8b-9c0d-1e2f3a4b5c6d', Response.Data[1].Id);
    CheckEquals('GET', Response.Data[1].Method);
    CheckNull(Response.Data[0].RequestBody);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.LogRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TLogResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"log","id":"37e4414c-5e25-4dbc-a071-43552a4bd53b",' +
      '"created_at":"2026-03-30 13:43:54.622865+00",' +
      '"endpoint":"/emails","method":"POST","response_status":200,' +
      '"user_agent":"resend-node:6.0.3",' +
      '"request_body":{"from":"Acme <onboarding@resend.dev>"},' +
      '"response_body":{"id":"4ef9a417-02e9-4d39-ad75-9611e0fcc33c"}}';

    Response := Client.LogRetrieve('37e4414c-5e25-4dbc-a071-43552a4bd53b');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/logs/37e4414c-5e25-4dbc-a071-43552a4bd53b', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('37e4414c-5e25-4dbc-a071-43552a4bd53b', Response.Id);
      CheckEquals(200, Response.ResponseStatus);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.LogListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TLogListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.LogList(20, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/logs?limit=20&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TApiKeyCreateResponseTests.ParsesCreatePayload;
var
  Response: TApiKeyCreateResponse;
begin
  Response := TApiKeyCreateResponse.CreateFromJson(
    '{' +
    '"id":"dacf4072-4119-4d88-932f-6202748ac7c8",' +
    '"object":"api_key",' +
    '"token":"re_c1tpEyD8_NKFusih9vKVQknRAQfmFcWCv"' +
    '}');
  try
    CheckEquals('api_key', Response.ObjectType);
    CheckEquals('dacf4072-4119-4d88-932f-6202748ac7c8', Response.Id);
    CheckEquals('re_c1tpEyD8_NKFusih9vKVQknRAQfmFcWCv', Response.Token);
  finally
    Response.Free;
  end;
end;

procedure TApiKeyListResponseTests.ParsesListPayload;
var
  Response: TApiKeyListResponse;
begin
  Response := TApiKeyListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"id":"91f3200a-df72-4654-b0cd-f202395f5354",' +
      '"name":"Production",' +
      '"created_at":"2026-04-08 00:11:13.110779+00",' +
      '"last_used_at":"2026-11-01 17:09:51.813959+00"' +
    '}]}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('91f3200a-df72-4654-b0cd-f202395f5354', Response.Data[0].Id);
    CheckEquals('Production', Response.Data[0].Name);
    CheckEquals('2026-11-01 17:09:51.813959+00', Response.Data[0].LastUsedAt);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.ApiKeyCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TApiKeyCreateResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse :=
      '{"id":"dacf4072-4119-4d88-932f-6202748ac7c8","object":"api_key",' +
      '"token":"re_c1tpEyD8_NKFusih9vKVQknRAQfmFcWCv"}';

    Response := Client.ApiKeyCreate('Production', 'sending_access', '');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/api-keys', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('dacf4072-4119-4d88-932f-6202748ac7c8', Response.Id);
      CheckEquals('re_c1tpEyD8_NKFusih9vKVQknRAQfmFcWCv', Response.Token);
      Check(Pos('"name"', Http.LastBody) > 0);
      Check(Pos('"permission"', Http.LastBody) > 0);
      Check(Pos('"domain_id"', Http.LastBody) = 0);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.ApiKeyListUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TApiKeyListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"list","has_more":false,"data":[' +
      '{"id":"91f3200a-df72-4654-b0cd-f202395f5354","name":"Production",' +
      '"created_at":"2026-04-08 00:11:13.110779+00","last_used_at":"2026-11-01 17:09:51.813959+00"}' +
      ']}';

    Response := Client.ApiKeyList;
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/api-keys', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals(1, Response.Data.Count);
      CheckEquals('Production', Response.Data[0].Name);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.ApiKeyDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TApiKeyDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"api_key","id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e","deleted":true}';

    Response := Client.ApiKeyDelete('b6d24b8e-af0b-4c3c-be0c-359bbd97381e');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/api-keys/b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TContactMessageTests.ToJsonIncludesFields;
var
  Msg: TContactMessage;
  Json: string;
begin
  Msg := TContactMessage.Create;
  try
    Msg.Email := 'steve.wozniak@gmail.com';
    Msg.FirstName := 'Steve';
    Msg.LastName := 'Wozniak';
    Msg.Unsubscribed := False;

    Json := Msg.ToJson;

    Check(Pos('"email":"steve.wozniak@gmail.com"', Json) > 0);
    Check(Pos('"first_name":"Steve"', Json) > 0);
    Check(Pos('"last_name":"Wozniak"', Json) > 0);
    Check(Pos('"unsubscribed":false', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TContactMessageTests.ToJsonOmitsEmptyOptionalFields;
var
  Msg: TContactMessage;
  Json: string;
begin
  Msg := TContactMessage.Create;
  try
    Msg.Unsubscribed := True;

    Json := Msg.ToJson;

    Check(Pos('"email"', Json) = 0);
    Check(Pos('"first_name"', Json) = 0);
    Check(Pos('"last_name"', Json) = 0);
    Check(Pos('"unsubscribed":true', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TContactResponseTests.ParsesRetrievePayload;
var
  Response: TContactResponse;
begin
  Response := TContactResponse.CreateFromJson(
    '{' +
    '"object":"contact",' +
    '"id":"e169aa45-1ecf-4183-9955-b1499d5701d3",' +
    '"email":"steve.wozniak@gmail.com",' +
    '"first_name":"Steve",' +
    '"last_name":"Wozniak",' +
    '"created_at":"2026-10-06 23:47:56.678+00",' +
    '"unsubscribed":false,' +
    '"properties":{"company_name":"Acme Corp","department":"Engineering"}' +
    '}');
  try
    CheckEquals('contact', Response.ObjectType);
    CheckEquals('e169aa45-1ecf-4183-9955-b1499d5701d3', Response.Id);
    CheckEquals('steve.wozniak@gmail.com', Response.Email);
    CheckEquals('Steve', Response.FirstName);
    CheckEquals('Wozniak', Response.LastName);
    CheckEquals('2026-10-06 23:47:56.678+00', Response.CreatedAt);
    CheckEquals(False, Response.Unsubscribed);
    CheckNotNull(Response.Properties);
    CheckEquals('Acme Corp', Response.Properties.GetValue('company_name').Value);
  finally
    Response.Free;
  end;
end;

procedure TContactListResponseTests.ParsesListPayload;
var
  Response: TContactListResponse;
begin
  Response := TContactListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"id":"e169aa45-1ecf-4183-9955-b1499d5701d3",' +
      '"email":"steve.wozniak@gmail.com",' +
      '"first_name":"Steve",' +
      '"last_name":"Wozniak",' +
      '"created_at":"2026-10-06 23:47:56.678+00",' +
      '"unsubscribed":false' +
    '}]}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('e169aa45-1ecf-4183-9955-b1499d5701d3', Response.Data[0].Id);
    CheckEquals('steve.wozniak@gmail.com', Response.Data[0].Email);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.ContactCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TContactMessage;
  Response: TContactIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TContactMessage.Create;
  try
    Http.PostResponse := '{"object":"contact","id":"479e3145-dd38-476b-932c-529ceb705947"}';
    Msg.Email := 'steve.wozniak@gmail.com';
    Msg.FirstName := 'Steve';
    Msg.LastName := 'Wozniak';

    Response := Client.ContactCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/contacts', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('479e3145-dd38-476b-932c-529ceb705947', Response.Id);
      Check(Pos('"email"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.ContactRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TContactResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"contact","id":"e169aa45-1ecf-4183-9955-b1499d5701d3",' +
      '"email":"steve.wozniak@gmail.com","first_name":"Steve","last_name":"Wozniak",' +
      '"created_at":"2026-10-06 23:47:56.678+00","unsubscribed":false,"properties":{}}';

    Response := Client.ContactRetrieve('e169aa45-1ecf-4183-9955-b1499d5701d3');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/contacts/e169aa45-1ecf-4183-9955-b1499d5701d3', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('e169aa45-1ecf-4183-9955-b1499d5701d3', Response.Id);
      CheckEquals('steve.wozniak@gmail.com', Response.Email);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.ContactListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TContactListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.ContactList(15, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/contacts?limit=15&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.ContactUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TContactMessage;
  Response: TContactIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TContactMessage.Create;
  try
    Http.PatchResponse := '{"object":"contact","id":"479e3145-dd38-476b-932c-529ceb705947"}';
    Msg.Unsubscribed := True;

    Response := Client.ContactUpdate('e169aa45-1ecf-4183-9955-b1499d5701d3', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/contacts/e169aa45-1ecf-4183-9955-b1499d5701d3', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('479e3145-dd38-476b-932c-529ceb705947', Response.Id);
      Check(Pos('"unsubscribed":true', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.ContactDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TContactDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"contact","contact":"520784e2-887d-4c25-b53c-4ad46ad38100","deleted":true}';

    Response := Client.ContactDelete('520784e2-887d-4c25-b53c-4ad46ad38100');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/contacts/520784e2-887d-4c25-b53c-4ad46ad38100', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('520784e2-887d-4c25-b53c-4ad46ad38100', Response.Contact);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TSegmentResponseTests.ParsesRetrievePayload;
var
  Response: TSegmentResponse;
begin
  Response := TSegmentResponse.CreateFromJson(
    '{' +
    '"object":"segment",' +
    '"id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
    '"name":"Registered Users",' +
    '"created_at":"2026-10-06 22:59:55.977+00"' +
    '}');
  try
    CheckEquals('segment', Response.ObjectType);
    CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.Id);
    CheckEquals('Registered Users', Response.Name);
    CheckEquals('2026-10-06 22:59:55.977+00', Response.CreatedAt);
  finally
    Response.Free;
  end;
end;

procedure TSegmentListResponseTests.ParsesListPayload;
var
  Response: TSegmentListResponse;
begin
  Response := TSegmentListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"name":"Registered Users",' +
      '"created_at":"2026-10-06 22:59:55.977+00"' +
    '}]}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.Data[0].Id);
    CheckEquals('Registered Users', Response.Data[0].Name);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.SegmentCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TSegmentResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse :=
      '{"object":"segment","id":"78261eea-8f8b-4381-83c6-79fa7120f1cf","name":"Registered Users"}';

    Response := Client.SegmentCreate('Registered Users');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/segments', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.Id);
      CheckEquals('Registered Users', Response.Name);
      Check(Pos('"name":"Registered Users"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.SegmentRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TSegmentResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"segment","id":"78261eea-8f8b-4381-83c6-79fa7120f1cf",' +
      '"name":"Registered Users","created_at":"2026-10-06 22:59:55.977+00"}';

    Response := Client.SegmentRetrieve('78261eea-8f8b-4381-83c6-79fa7120f1cf');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/segments/78261eea-8f8b-4381-83c6-79fa7120f1cf', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.SegmentListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TSegmentListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.SegmentList(25, '', 'before-id');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/segments?limit=25&before=before-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.SegmentDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TSegmentDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"segment","id":"78261eea-8f8b-4381-83c6-79fa7120f1cf","deleted":true}';

    Response := Client.SegmentDelete('78261eea-8f8b-4381-83c6-79fa7120f1cf');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/segments/78261eea-8f8b-4381-83c6-79fa7120f1cf', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('78261eea-8f8b-4381-83c6-79fa7120f1cf', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.SegmentContactListUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TContactListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse :=
    '{"object":"list","has_more":false,"data":[' +
    '{"id":"e169aa45-1ecf-4183-9955-b1499d5701d3","email":"steve.wozniak@gmail.com",' +
    '"first_name":"Steve","last_name":"Wozniak",' +
    '"created_at":"2026-10-06 23:47:56.678+00","unsubscribed":false}]}';

  Response := Client.SegmentContactList('78261eea-8f8b-4381-83c6-79fa7120f1cf', 10, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/segments/78261eea-8f8b-4381-83c6-79fa7120f1cf/contacts?limit=10&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('steve.wozniak@gmail.com', Response.Data[0].Email);
  finally
    Response.Free;
  end;
end;

procedure TTemplateMessageTests.ToJsonIncludesFields;
var
  Msg: TTemplateMessage;
  Json: string;
begin
  Msg := TTemplateMessage.Create;
  try
    Msg.Name := 'reset-password';
    Msg.Html := '<h1>Hello!</h1>';
    Msg.Alias := 'reset-password';
    Msg.From := 'Acme <onboarding@resend.dev>';
    Msg.Subject := 'Reset your password';
    Msg.Text := 'Hello!';
    Msg.ReplyTo := ['reply@example.com'];

    Json := Msg.ToJson;

    Check(Pos('"name":"reset-password"', Json) > 0);
    Check(Pos('"html":"<h1>Hello!</h1>"', Json) > 0);
    Check(Pos('"alias":"reset-password"', Json) > 0);
    Check(Pos('"from":"Acme <onboarding@resend.dev>"', Json) > 0);
    Check(Pos('"subject":"Reset your password"', Json) > 0);
    Check(Pos('"text":"Hello!"', Json) > 0);
    Check(Pos('"reply_to"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TTemplateMessageTests.ToJsonOmitsEmptyFields;
var
  Msg: TTemplateMessage;
  Json: string;
begin
  Msg := TTemplateMessage.Create;
  try
    Msg.Name := 'welcome';
    Msg.Html := '<p>Hi</p>';

    Json := Msg.ToJson;

    Check(Pos('"name":"welcome"', Json) > 0);
    Check(Pos('"html":"<p>Hi</p>"', Json) > 0);
    Check(Pos('"alias"', Json) = 0);
    Check(Pos('"from"', Json) = 0);
    Check(Pos('"subject"', Json) = 0);
    Check(Pos('"text"', Json) = 0);
    Check(Pos('"reply_to"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TTemplateResponseTests.ParsesRetrievePayload;
var
  Response: TTemplateResponse;
begin
  Response := TTemplateResponse.CreateFromJson(
    '{' +
    '"object":"template",' +
    '"id":"34a080c9-b17d-4187-ad80-5af20266e535",' +
    '"current_version_id":"b2693018-7abb-4b4b-b4cb-aadf72dc06bd",' +
    '"alias":"reset-password",' +
    '"name":"reset-password",' +
    '"created_at":"2026-10-06 23:47:56.678+00",' +
    '"updated_at":"2026-10-06 23:47:56.678+00",' +
    '"status":"published",' +
    '"published_at":"2026-10-06 23:47:56.678+00",' +
    '"from":"John Doe <john.doe@example.com>",' +
    '"subject":"Hello, world!",' +
    '"reply_to":null,' +
    '"html":"<h1>Hello, world!</h1>",' +
    '"text":"Hello, world!",' +
    '"variables":[{"id":"e169aa45-1ecf-4183-9955-b1499d5701d3","key":"user_name","type":"string","fallback_value":"John Doe"}],' +
    '"has_unpublished_versions":true' +
    '}');
  try
    CheckEquals('template', Response.ObjectType);
    CheckEquals('34a080c9-b17d-4187-ad80-5af20266e535', Response.Id);
    CheckEquals('b2693018-7abb-4b4b-b4cb-aadf72dc06bd', Response.CurrentVersionId);
    CheckEquals('reset-password', Response.Alias);
    CheckEquals('reset-password', Response.Name);
    CheckEquals('published', Response.Status);
    CheckEquals('John Doe <john.doe@example.com>', Response.From);
    CheckEquals('Hello, world!', Response.Subject);
    CheckEquals('<h1>Hello, world!</h1>', Response.Html);
    CheckEquals(True, Response.HasUnpublishedVersions);
    CheckEquals(1, Response.Variables.Count);
    CheckEquals('user_name', Response.Variables[0].GetValue('key').Value);
  finally
    Response.Free;
  end;
end;

procedure TTemplateListResponseTests.ParsesListPayload;
var
  Response: TTemplateListResponse;
begin
  Response := TTemplateListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"data":[' +
      '{"id":"e169aa45-1ecf-4183-9955-b1499d5701d3","name":"reset-password",' +
      '"status":"draft","published_at":null,"created_at":"2026-10-06 23:47:56.678+00",' +
      '"updated_at":"2026-10-06 23:47:56.678+00","alias":"reset-password"},' +
      '{"id":"b7f9c2e1-1234-4abc-9def-567890abcdef","name":"welcome-message",' +
      '"status":"published","published_at":"2026-10-06 23:47:56.678+00",' +
      '"created_at":"2026-10-06 23:47:56.678+00","updated_at":"2026-10-06 23:47:56.678+00",' +
      '"alias":"welcome-message"}' +
    '],' +
    '"has_more":false' +
    '}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(2, Response.Data.Count);
    CheckEquals('e169aa45-1ecf-4183-9955-b1499d5701d3', Response.Data[0].Id);
    CheckEquals('draft', Response.Data[0].Status);
    CheckEquals('welcome-message', Response.Data[1].Name);
    CheckEquals('published', Response.Data[1].Status);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.TemplateCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TTemplateMessage;
  Response: TTemplateIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TTemplateMessage.Create;
  try
    Http.PostResponse := '{"id":"49a3999c-0ce1-4ea6-ab68-afcd6dc2e794","object":"template"}';
    Msg.Name := 'reset-password';
    Msg.Html := '<h1>Hello!</h1>';

    Response := Client.TemplateCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/templates', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('49a3999c-0ce1-4ea6-ab68-afcd6dc2e794', Response.Id);
      Check(Pos('"name"', Http.LastBody) > 0);
      Check(Pos('"html"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.TemplateRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTemplateResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"template","id":"34a080c9-b17d-4187-ad80-5af20266e535",' +
      '"alias":"reset-password","name":"reset-password","status":"published",' +
      '"reply_to":null,"html":"<h1>Hi</h1>","text":"Hi","variables":[]}';

    Response := Client.TemplateRetrieve('34a080c9-b17d-4187-ad80-5af20266e535');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/templates/34a080c9-b17d-4187-ad80-5af20266e535', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('34a080c9-b17d-4187-ad80-5af20266e535', Response.Id);
      CheckEquals('reset-password', Response.Alias);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.TemplateListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTemplateListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","data":[],"has_more":false}';

  Response := Client.TemplateList(2, '34a080c9-b17d-4187-ad80-5af20266e535', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/templates?limit=2&after=34a080c9-b17d-4187-ad80-5af20266e535', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.TemplateUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TTemplateMessage;
  Response: TTemplateIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TTemplateMessage.Create;
  try
    Http.PatchResponse := '{"id":"34a080c9-b17d-4187-ad80-5af20266e535","object":"template"}';
    Msg.Subject := 'Updated subject';

    Response := Client.TemplateUpdate('34a080c9-b17d-4187-ad80-5af20266e535', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/templates/34a080c9-b17d-4187-ad80-5af20266e535', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('34a080c9-b17d-4187-ad80-5af20266e535', Response.Id);
      Check(Pos('"subject":"Updated subject"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.TemplateDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTemplateDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"template","id":"34a080c9-b17d-4187-ad80-5af20266e535","deleted":true}';

    Response := Client.TemplateDelete('34a080c9-b17d-4187-ad80-5af20266e535');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/templates/34a080c9-b17d-4187-ad80-5af20266e535', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('34a080c9-b17d-4187-ad80-5af20266e535', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.TemplateDuplicateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTemplateIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse := '{"object":"template","id":"e169aa45-1ecf-4183-9955-b1499d5701d3"}';

    Response := Client.TemplateDuplicate('34a080c9-b17d-4187-ad80-5af20266e535');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/templates/34a080c9-b17d-4187-ad80-5af20266e535/duplicate', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('e169aa45-1ecf-4183-9955-b1499d5701d3', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.TemplatePublishUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTemplateIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse := '{"id":"34a080c9-b17d-4187-ad80-5af20266e535","object":"template"}';

    Response := Client.TemplatePublish('34a080c9-b17d-4187-ad80-5af20266e535');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/templates/34a080c9-b17d-4187-ad80-5af20266e535/publish', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('34a080c9-b17d-4187-ad80-5af20266e535', Response.Id);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TWebhookMessageTests.ToJsonIncludesFields;
var
  Msg: TWebhookMessage;
  Json: string;
begin
  Msg := TWebhookMessage.Create;
  try
    Msg.Endpoint := 'https://example.com/handler';
    Msg.Events := ['email.sent', 'email.delivered'];
    Msg.Status := 'enabled';

    Json := Msg.ToJson;

    Check(Pos('"endpoint":"https://example.com/handler"', Json) > 0);
    Check(Pos('"events":["email.sent","email.delivered"]', Json) > 0);
    Check(Pos('"status":"enabled"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TWebhookMessageTests.ToJsonOmitsEmptyFields;
var
  Msg: TWebhookMessage;
  Json: string;
begin
  Msg := TWebhookMessage.Create;
  try
    Msg.Endpoint := 'https://example.com/handler';
    Msg.Events := ['email.sent'];

    Json := Msg.ToJson;

    Check(Pos('"endpoint"', Json) > 0);
    Check(Pos('"events"', Json) > 0);
    Check(Pos('"status"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TWebhookResponseTests.ParsesRetrievePayload;
var
  Response: TWebhookResponse;
begin
  Response := TWebhookResponse.CreateFromJson(
    '{' +
    '"object":"webhook",' +
    '"id":"4dd369bc-aa82-4ff3-97de-514ae3000ee0",' +
    '"created_at":"2026-08-22 15:28:00.000+00",' +
    '"status":"enabled",' +
    '"endpoint":"https://example.com/handler",' +
    '"events":["email.sent"],' +
    '"signing_secret":"whsec_xxxxxxxxxx"' +
    '}');
  try
    CheckEquals('webhook', Response.ObjectType);
    CheckEquals('4dd369bc-aa82-4ff3-97de-514ae3000ee0', Response.Id);
    CheckEquals('enabled', Response.Status);
    CheckEquals('https://example.com/handler', Response.Endpoint);
    CheckEquals('whsec_xxxxxxxxxx', Response.SigningSecret);
    CheckEquals(1, Length(Response.Events));
    CheckEquals('email.sent', Response.Events[0]);
  finally
    Response.Free;
  end;
end;

procedure TWebhookListResponseTests.ParsesListPayload;
var
  Response: TWebhookListResponse;
begin
  Response := TWebhookListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[' +
      '{"id":"7ab123cd-ef45-6789-abcd-ef0123456789","created_at":"2026-09-10 10:15:30.000+00",' +
      '"status":"disabled","endpoint":"https://first-webhook.example.com/handler","events":["email.sent"]},' +
      '{"id":"4dd369bc-aa82-4ff3-97de-514ae3000ee0","created_at":"2026-08-22 15:28:00.000+00",' +
      '"status":"enabled","endpoint":"https://second-webhook.example.com/receive","events":["email.received"]}' +
    ']}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(2, Response.Data.Count);
    CheckEquals('7ab123cd-ef45-6789-abcd-ef0123456789', Response.Data[0].Id);
    CheckEquals('disabled', Response.Data[0].Status);
    CheckEquals('enabled', Response.Data[1].Status);
    CheckEquals('email.received', Response.Data[1].Events[0]);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.WebhookCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TWebhookMessage;
  Response: TWebhookResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TWebhookMessage.Create;
  try
    Http.PostResponse :=
      '{"object":"webhook","id":"4dd369bc-aa82-4ff3-97de-514ae3000ee0","signing_secret":"whsec_xxxxxxxxxx"}';
    Msg.Endpoint := 'https://example.com/handler';
    Msg.Events := ['email.sent'];

    Response := Client.WebhookCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/webhooks', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('4dd369bc-aa82-4ff3-97de-514ae3000ee0', Response.Id);
      CheckEquals('whsec_xxxxxxxxxx', Response.SigningSecret);
      Check(Pos('"endpoint"', Http.LastBody) > 0);
      Check(Pos('"events"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.WebhookRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TWebhookResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"webhook","id":"4dd369bc-aa82-4ff3-97de-514ae3000ee0",' +
      '"created_at":"2026-08-22 15:28:00.000+00","status":"enabled",' +
      '"endpoint":"https://example.com/handler","events":["email.sent"],' +
      '"signing_secret":"whsec_xxxxxxxxxx"}';

    Response := Client.WebhookRetrieve('4dd369bc-aa82-4ff3-97de-514ae3000ee0');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/webhooks/4dd369bc-aa82-4ff3-97de-514ae3000ee0', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('4dd369bc-aa82-4ff3-97de-514ae3000ee0', Response.Id);
      CheckEquals('enabled', Response.Status);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.WebhookListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TWebhookListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.WebhookList(30, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/webhooks?limit=30&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.WebhookUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TWebhookMessage;
  Response: TWebhookIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TWebhookMessage.Create;
  try
    Http.PatchResponse := '{"object":"webhook","id":"430eed87-632a-4ea6-90db-0aace67ec228"}';
    Msg.Status := 'disabled';

    Response := Client.WebhookUpdate('430eed87-632a-4ea6-90db-0aace67ec228', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/webhooks/430eed87-632a-4ea6-90db-0aace67ec228', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('430eed87-632a-4ea6-90db-0aace67ec228', Response.Id);
      Check(Pos('"status":"disabled"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.WebhookDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TWebhookDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"webhook","id":"4dd369bc-aa82-4ff3-97de-514ae3000ee0","deleted":true}';

    Response := Client.WebhookDelete('4dd369bc-aa82-4ff3-97de-514ae3000ee0');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/webhooks/4dd369bc-aa82-4ff3-97de-514ae3000ee0', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('4dd369bc-aa82-4ff3-97de-514ae3000ee0', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TAutomationMessageTests.ToJsonIncludesFields;
var
  Msg: TAutomationMessage;
  Json: string;
begin
  Msg := TAutomationMessage.Create;
  try
    Msg.Name := 'Welcome series';
    Msg.Status := 'enabled';

    Json := Msg.ToJson;

    Check(Pos('"name":"Welcome series"', Json) > 0);
    Check(Pos('"status":"enabled"', Json) > 0);
    Check(Pos('"steps"', Json) = 0);
    Check(Pos('"connections"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TAutomationMessageTests.ToJsonEmbedsStepsAndConnections;
var
  Msg: TAutomationMessage;
  Json: string;
begin
  Msg := TAutomationMessage.Create;
  try
    Msg.Name := 'Welcome series';
    Msg.StepsJson := '[{"key":"start","type":"trigger","config":{"event_name":"user.created"}}]';
    Msg.ConnectionsJson := '[{"from":"start","to":"welcome","type":"default"}]';

    Json := Msg.ToJson;

    Check(Pos('"steps":[{', Json) > 0);
    Check(Pos('"event_name":"user.created"', Json) > 0);
    Check(Pos('"connections":[{', Json) > 0);
    Check(Pos('"from":"start"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TAutomationResponseTests.ParsesRetrievePayload;
var
  Response: TAutomationResponse;
begin
  Response := TAutomationResponse.CreateFromJson(
    '{' +
    '"object":"automation",' +
    '"id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd",' +
    '"name":"Welcome series",' +
    '"status":"disabled",' +
    '"created_at":"2026-10-01 12:00:00.000000+00",' +
    '"updated_at":"2026-10-01 12:00:00.000000+00",' +
    '"steps":[' +
      '{"key":"start","type":"trigger","config":{"event_name":"user.created"}},' +
      '{"key":"welcome","type":"send_email","config":{"template":{"id":"34a080c9"}}}' +
    '],' +
    '"connections":[{"from":"start","to":"welcome","type":"default"}]' +
    '}');
  try
    CheckEquals('automation', Response.ObjectType);
    CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
    CheckEquals('Welcome series', Response.Name);
    CheckEquals('disabled', Response.Status);
    CheckEquals(2, Response.Steps.Count);
    CheckEquals('start', Response.Steps[0].GetValue('key').Value);
    CheckEquals(1, Response.Connections.Count);
    CheckEquals('welcome', Response.Connections[0].GetValue('to').Value);
  finally
    Response.Free;
  end;
end;

procedure TAutomationRunResponseTests.ParsesRetrievePayload;
var
  Response: TAutomationRunResponse;
begin
  Response := TAutomationRunResponse.CreateFromJson(
    '{' +
    '"object":"automation_run",' +
    '"id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890",' +
    '"status":"completed",' +
    '"started_at":"2026-10-01 12:00:00.000000+00",' +
    '"completed_at":"2026-10-01 12:05:00.000000+00",' +
    '"created_at":"2026-10-01 12:00:00.000000+00",' +
    '"steps":[' +
      '{"key":"start","type":"trigger","status":"completed"},' +
      '{"key":"welcome","type":"send_email","status":"completed"}' +
    ']' +
    '}');
  try
    CheckEquals('automation_run', Response.ObjectType);
    CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
    CheckEquals('completed', Response.Status);
    CheckEquals('2026-10-01 12:05:00.000000+00', Response.CompletedAt);
    CheckEquals(2, Response.Steps.Count);
    CheckEquals('welcome', Response.Steps[1].GetValue('key').Value);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.AutomationCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TAutomationMessage;
  Response: TAutomationIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TAutomationMessage.Create;
  try
    Http.PostResponse := '{"object":"automation","id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd"}';
    Msg.Name := 'Welcome series';

    Response := Client.AutomationCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/automations', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
      Check(Pos('"name":"Welcome series"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"automation","id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd",' +
      '"name":"Welcome series","status":"disabled","steps":[],"connections":[]}';

    Response := Client.AutomationRetrieve('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
      CheckEquals('Welcome series', Response.Name);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.AutomationList(20, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/automations?limit=20&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.AutomationUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TAutomationMessage;
  Response: TAutomationIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TAutomationMessage.Create;
  try
    Http.PatchResponse := '{"object":"automation","id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd"}';
    Msg.Status := 'enabled';

    Response := Client.AutomationUpdate('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
      Check(Pos('"status":"enabled"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"automation","id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd","deleted":true}';

    Response := Client.AutomationDelete('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationStopUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PostResponse :=
      '{"object":"automation","id":"c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd","status":"disabled"}';

    Response := Client.AutomationStop('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd');
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd/stop', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', Response.Id);
      CheckEquals('disabled', Response.Status);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationRunRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationRunResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"automation_run","id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890",' +
      '"status":"completed","started_at":"2026-10-01 12:00:00.000000+00",' +
      '"completed_at":"2026-10-01 12:05:00.000000+00","created_at":"2026-10-01 12:00:00.000000+00","steps":[]}';

    Response := Client.AutomationRunRetrieve(
      'c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd',
      'a1b2c3d4-e5f6-7890-abcd-ef1234567890');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd/runs/a1b2c3d4-e5f6-7890-abcd-ef1234567890', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
      CheckEquals('completed', Response.Status);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.AutomationRunListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TAutomationRunListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.AutomationRunList('c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd', 10, '', 'before-id');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/automations/c9b16d4f-ba6c-4e2e-b044-6bf4404e57fd/runs?limit=10&before=before-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TEventMessageTests.ToJsonIncludesNameAndSchema;
var
  Msg: TEventMessage;
  Json: string;
begin
  Msg := TEventMessage.Create;
  try
    Msg.Name := 'user.created';
    Msg.SchemaJson := '{"plan":"string"}';

    Json := Msg.ToJson;

    Check(Pos('"name":"user.created"', Json) > 0);
    Check(Pos('"schema":{', Json) > 0);
    Check(Pos('"plan":"string"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TEventSendMessageTests.ToJsonIncludesFields;
var
  Msg: TEventSendMessage;
  Json: string;
begin
  Msg := TEventSendMessage.Create;
  try
    Msg.Event := 'user.created';
    Msg.Email := 'steve@example.com';
    Msg.PayloadJson := '{"plan":"pro"}';

    Json := Msg.ToJson;

    Check(Pos('"event":"user.created"', Json) > 0);
    Check(Pos('"email":"steve@example.com"', Json) > 0);
    Check(Pos('"payload":{', Json) > 0);
    Check(Pos('"plan":"pro"', Json) > 0);
    Check(Pos('"contact_id"', Json) = 0);
  finally
    Msg.Free;
  end;
end;

procedure TEventResponseTests.ParsesRetrievePayload;
var
  Response: TEventResponse;
begin
  Response := TEventResponse.CreateFromJson(
    '{' +
    '"object":"event",' +
    '"id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890",' +
    '"name":"user.created",' +
    '"schema":{"plan":"string"},' +
    '"created_at":"2026-10-01 12:00:00.000000+00",' +
    '"updated_at":"2026-10-01 12:00:00.000000+00"' +
    '}');
  try
    CheckEquals('event', Response.ObjectType);
    CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
    CheckEquals('user.created', Response.Name);
    CheckNotNull(Response.Schema);
    CheckEquals('string', Response.Schema.GetValue('plan').Value);
  finally
    Response.Free;
  end;
end;

procedure TEventListResponseTests.ParsesListPayload;
var
  Response: TEventListResponse;
begin
  Response := TEventListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[' +
      '{"id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890","name":"user.created",' +
      '"schema":{"plan":"string"},"created_at":"2026-10-01 12:00:00.000000+00",' +
      '"updated_at":"2026-10-01 12:00:00.000000+00"},' +
      '{"id":"b2c3d4e5-f6a7-8901-bcde-f12345678901","name":"user.upgraded",' +
      '"schema":null,"created_at":"2026-09-15 08:30:00.000000+00",' +
      '"updated_at":"2026-09-20 14:00:00.000000+00"}' +
    ']}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(2, Response.Data.Count);
    CheckEquals('user.created', Response.Data[0].Name);
    CheckNotNull(Response.Data[0].Schema);
    CheckEquals('user.upgraded', Response.Data[1].Name);
    CheckNull(Response.Data[1].Schema);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EventCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TEventMessage;
  Response: TEventIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TEventMessage.Create;
  try
    Http.PostResponse := '{"object":"event","id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890"}';
    Msg.Name := 'user.created';

    Response := Client.EventCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/events', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
      Check(Pos('"name":"user.created"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.EventRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEventResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"event","id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890",' +
      '"name":"user.created","schema":{"plan":"string"},' +
      '"created_at":"2026-10-01 12:00:00.000000+00","updated_at":"2026-10-01 12:00:00.000000+00"}';

    Response := Client.EventRetrieve('user.created');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/events/user.created', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('user.created', Response.Name);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.EventListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEventListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.EventList(20, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/events?limit=20&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.EventUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEventIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.PatchResponse := '{"object":"event","id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890"}';

    Response := Client.EventUpdate('user.created', '{"plan":"string","seats":"number"}');
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/events/user.created', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
      Check(Pos('"schema":{', Http.LastBody) > 0);
      Check(Pos('"seats":"number"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.EventDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEventDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"event","id":"a1b2c3d4-e5f6-7890-abcd-ef1234567890","deleted":true}';

    Response := Client.EventDelete('user.created');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/events/user.created', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('a1b2c3d4-e5f6-7890-abcd-ef1234567890', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.EventSendUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TEventSendMessage;
  Response: TEventSendResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TEventSendMessage.Create;
  try
    Http.PostResponse := '{"object":"event","event":"user.created"}';
    Msg.Event := 'user.created';
    Msg.Email := 'steve@example.com';
    Msg.PayloadJson := '{"plan":"pro"}';

    Response := Client.EventSend(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/events/send', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('user.created', Response.Event);
      Check(Pos('"event":"user.created"', Http.LastBody) > 0);
      Check(Pos('"payload":{', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TTopicMessageTests.ToJsonIncludesFields;
var
  Msg: TTopicMessage;
  Json: string;
begin
  Msg := TTopicMessage.Create;
  try
    Msg.Name := 'Weekly Newsletter';
    Msg.Description := 'Weekly newsletter for our subscribers';
    Msg.DefaultSubscription := 'opt_in';
    Msg.Visibility := 'public';

    Json := Msg.ToJson;

    Check(Pos('"name":"Weekly Newsletter"', Json) > 0);
    Check(Pos('"description":"Weekly newsletter for our subscribers"', Json) > 0);
    Check(Pos('"default_subscription":"opt_in"', Json) > 0);
    Check(Pos('"visibility":"public"', Json) > 0);
  finally
    Msg.Free;
  end;
end;

procedure TTopicResponseTests.ParsesRetrievePayload;
var
  Response: TTopicResponse;
begin
  Response := TTopicResponse.CreateFromJson(
    '{' +
    '"object":"topic",' +
    '"id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e",' +
    '"name":"Weekly Newsletter",' +
    '"description":"Weekly newsletter for our subscribers",' +
    '"default_subscription":"opt_in",' +
    '"visibility":"public",' +
    '"created_at":"2026-04-08 00:11:13.110779+00"' +
    '}');
  try
    CheckEquals('topic', Response.ObjectType);
    CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
    CheckEquals('Weekly Newsletter', Response.Name);
    CheckEquals('Weekly newsletter for our subscribers', Response.Description);
    CheckEquals('opt_in', Response.DefaultSubscription);
    CheckEquals('public', Response.Visibility);
    CheckEquals('2026-04-08 00:11:13.110779+00', Response.CreatedAt);
  finally
    Response.Free;
  end;
end;

procedure TTopicListResponseTests.ParsesListPayload;
var
  Response: TTopicListResponse;
begin
  Response := TTopicListResponse.CreateFromJson(
    '{' +
    '"object":"list",' +
    '"has_more":false,' +
    '"data":[{' +
      '"id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e",' +
      '"name":"Weekly Newsletter",' +
      '"description":"Weekly newsletter for our subscribers",' +
      '"default_subscription":"opt_in",' +
      '"visibility":"public",' +
      '"created_at":"2026-04-08 00:11:13.110779+00"' +
    '}]}');
  try
    CheckEquals('list', Response.ObjectType);
    CheckEquals(False, Response.HasMore);
    CheckEquals(1, Response.Data.Count);
    CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Data[0].Id);
    CheckEquals('Weekly Newsletter', Response.Data[0].Name);
    CheckEquals('opt_in', Response.Data[0].DefaultSubscription);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.TopicCreateUsesPost;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TTopicMessage;
  Response: TTopicIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TTopicMessage.Create;
  try
    Http.PostResponse := '{"object":"topic","id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e"}';
    Msg.Name := 'Weekly Newsletter';
    Msg.DefaultSubscription := 'opt_in';

    Response := Client.TopicCreate(Msg);
    try
      CheckEquals('POST', Http.LastMethod);
      CheckEquals('/topics', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
      Check(Pos('"name":"Weekly Newsletter"', Http.LastBody) > 0);
      Check(Pos('"default_subscription":"opt_in"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.TopicRetrieveUsesGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTopicResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse :=
      '{"object":"topic","id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e",' +
      '"name":"Weekly Newsletter","description":"Weekly newsletter for our subscribers",' +
      '"default_subscription":"opt_in","visibility":"public",' +
      '"created_at":"2026-04-08 00:11:13.110779+00"}';

    Response := Client.TopicRetrieve('b6d24b8e-af0b-4c3c-be0c-359bbd97381e');
    try
      CheckEquals('GET', Http.LastMethod);
      CheckEquals('/topics/b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
      CheckEquals('Weekly Newsletter', Response.Name);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.TopicListBuildsQueryString;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTopicListResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Http.GetResponse := '{"object":"list","has_more":false,"data":[]}';

  Response := Client.TopicList(10, 'after-id', '');
  try
    CheckEquals('GET', Http.LastMethod);
    CheckEquals('/topics?limit=10&after=after-id', Http.LastResource);
    CheckEquals('re_test', Http.LastApiKey);
    CheckEquals(0, Response.Data.Count);
  finally
    Response.Free;
  end;
end;

procedure TResendClientTests.TopicUpdateUsesPatch;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Msg: TTopicMessage;
  Response: TTopicIdResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  Msg := TTopicMessage.Create;
  try
    Http.PatchResponse := '{"object":"topic","id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e"}';
    Msg.Description := 'Updated description';
    Msg.Visibility := 'private';

    Response := Client.TopicUpdate('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Msg);
    try
      CheckEquals('PATCH', Http.LastMethod);
      CheckEquals('/topics/b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
      Check(Pos('"description":"Updated description"', Http.LastBody) > 0);
      Check(Pos('"visibility":"private"', Http.LastBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Msg.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.TopicDeleteUsesDelete;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TTopicDeleteResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.DeleteResponse :=
      '{"object":"topic","id":"b6d24b8e-af0b-4c3c-be0c-359bbd97381e","deleted":true}';

    Response := Client.TopicDelete('b6d24b8e-af0b-4c3c-be0c-359bbd97381e');
    try
      CheckEquals('DELETE', Http.LastMethod);
      CheckEquals('/topics/b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Http.LastResource);
      CheckEquals('re_test', Http.LastApiKey);
      CheckEquals('b6d24b8e-af0b-4c3c-be0c-359bbd97381e', Response.Id);
      CheckEquals(True, Response.Deleted);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.RequestEventsFireAroundGet;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    ResetEventLog;
    Http.GetResponse := '{"id":"e169aa45-1ecf-4183-9955-b1499d5701d3"}';
    Client.OnBeforeRequest := BeforeRequest;
    Client.OnAfterRequest := AfterRequest;

    Response := Client.EmailRetrieve('e169aa45-1ecf-4183-9955-b1499d5701d3');
    try
      CheckEquals(
        'before:GET:/emails/e169aa45-1ecf-4183-9955-b1499d5701d3|' +
        'after:GET:/emails/e169aa45-1ecf-4183-9955-b1499d5701d3',
        FEventLog);
    finally
      Response.Free;
    end;
  finally
    Client.Free;
  end;
end;

procedure TResendClientTests.RequestEventsFireAroundPostWithBody;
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

    Client.OnBeforeRequest := BeforeRequest;
    Client.OnAfterRequest := AfterRequest;

    Response := Client.EmailSend(Message);
    try
      CheckEquals('before:POST:/emails|after:POST:/emails', FEventLog);
      Check(Pos('"subject":"Hello"', FLastRequestBody) > 0);
    finally
      Response.Free;
    end;
  finally
    Message.Free;
    Client.Free;
  end;
end;

procedure TResendClientTests.RequestEventsUseClientAsSender;
var
  Http: TMockResendHttpClient;
  Client: TResendClient;
  Response: TEmailResponse;
begin
  Http := TMockResendHttpClient.Create;
  Client := TResendClient.Create('re_test', Http);
  try
    Http.GetResponse := '{"id":"e169aa45-1ecf-4183-9955-b1499d5701d3"}';
    Client.OnBeforeRequest := BeforeRequest;
    Client.OnAfterRequest := AfterRequest;

    Response := Client.EmailRetrieve('e169aa45-1ecf-4183-9955-b1499d5701d3');
    try
      Check(FLastRequestSender = Client);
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
