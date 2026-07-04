unit Resend4D;

interface

uses
  System.Classes, System.SysUtils, System.Generics.Collections, System.JSON,
  System.Net.HttpClient, System.Net.URLClient, System.NetEncoding,
  System.NetConsts, Resend4D.Types;

type
  IResendHttpClient = interface
    ['{CCF6A8A2-6E5E-4D8A-8F7A-1C5F1A7E7D1A}']
    function Get(const AResource, AApiKey: string): string;
    function Post(const AResource, AApiKey, AJsonBody: string): string;
    function Patch(const AResource, AApiKey, AJsonBody: string): string;
    function Delete(const AResource, AApiKey: string): string;
  end;

  TResendClientSendMailEvent = procedure(Sender: TObject; AEmailMessage: TEmailMessage) of object;

  TResendClientSendMailAfterEvent = procedure(Sender: TObject; AEmailMessage: TEmailMessage; AEmailResponse: TEmailResponse) of object;

  TResendClientRequestEvent = procedure(Sender: TObject; const AMethod, AResource, ARequestBody: string) of object;

  TResendClientResponseEvent = procedure(Sender: TObject; const AMethod, AResource, ARequestBody, AResponseBody: string) of object;

  TResendHttpClient = class(TInterfacedObject, IResendHttpClient)
  public
    function Get(const AResource, AApiKey: string): string;
    function Post(const AResource, AApiKey, AJsonBody: string): string;
    function Patch(const AResource, AApiKey, AJsonBody: string): string;
    function Delete(const AResource, AApiKey: string): string;
  end;

  // Wraps any IResendHttpClient and fires OnBeforeRequest/OnAfterRequest around
  // every call, so TResendClient gets request-level hooks without each of its
  // ~50 API methods having to invoke them individually.
  TResendHttpClientInterceptor = class(TInterfacedObject, IResendHttpClient)
  private
    FInner: IResendHttpClient;
    FOwner: TObject;
    FOnBeforeRequest: TResendClientRequestEvent;
    FOnAfterRequest: TResendClientResponseEvent;
    procedure DoBeforeRequest(const AMethod, AResource, ARequestBody: string);
    procedure DoAfterRequest(const AMethod, AResource, ARequestBody, AResponseBody: string);
  public
    constructor Create(const AInner: IResendHttpClient; const AOwner: TObject);

    function Get(const AResource, AApiKey: string): string;
    function Post(const AResource, AApiKey, AJsonBody: string): string;
    function Patch(const AResource, AApiKey, AJsonBody: string): string;
    function Delete(const AResource, AApiKey: string): string;

    property OnBeforeRequest: TResendClientRequestEvent read FOnBeforeRequest write FOnBeforeRequest;
    property OnAfterRequest: TResendClientResponseEvent read FOnAfterRequest write FOnAfterRequest;
  end;

  TResendClient = class
  private
    FApiKey: string;
    FHttpClient: IResendHttpClient;
    FInterceptor: TResendHttpClientInterceptor;
    FOnBeforeSendMail: TResendClientSendMailEvent;
    FOnAfterSendMail: TResendClientSendMailAfterEvent;
    FOnBeforeSendMailBatch: TResendClientSendMailEvent;
    FOnAfterSendMailBatch: TResendClientSendMailAfterEvent;
    procedure DoBeforeSendMail(const AEmailMessage: TEmailMessage);
    procedure DoAfterSendMail(const AEmailMessage: TEmailMessage; const AEmailResponse: TEmailResponse);
    function GetOnBeforeRequest: TResendClientRequestEvent;
    procedure SetOnBeforeRequest(const Value: TResendClientRequestEvent);
    function GetOnAfterRequest: TResendClientResponseEvent;
    procedure SetOnAfterRequest(const Value: TResendClientResponseEvent);
  public
    constructor Create(const ApiKey: string; const HttpClient: IResendHttpClient = nil);

    //Sending
    function EmailSend(AEmailMessage: TEmailMessage): TEmailResponse;
    function BatchEmailSend(AEmailMessage: TArray<TEmailMessage>): TObjectList<TEmailResponse>;
    function EmailRetrieve(const AEmailId: string): TEmailResponse;
    function EmailList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TEmailListResponse;
    function EmailUpdate(const AEmailId, AScheduledAt: string): TEmailResponse;
    function EmailCancel(const AEmailId: string): TEmailResponse;
    function AttachmentRetrieve(const AEmailId, AAttachmentId: string): TAttachmentResponse;
    function AttachmentList(const AEmailId: string): TAttachmentListResponse;

    //Receiving
    function ReceivedEmailRetrieve(const AEmailId: string; const AHtmlFormat: string = ''): TReceivedEmailResponse;
    function ReceivedEmailList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TReceivedEmailListResponse;
    function ReceivedAttachmentRetrieve(const AEmailId, AAttachmentId: string): TAttachmentResponse;
    function ReceivedAttachmentList(const AEmailId: string): TAttachmentListResponse;

    //Broadcasts
    function BroadcastCreate(ABroadcast: TBroadcastMessage): TBroadcastIdResponse;
    function BroadcastRetrieve(const ABroadcastId: string): TBroadcastResponse;
    function BroadcastList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TBroadcastListResponse;
    function BroadcastUpdate(const ABroadcastId: string; ABroadcast: TBroadcastMessage): TBroadcastIdResponse;
    function BroadcastSend(const ABroadcastId: string; const AScheduledAt: string = ''): TBroadcastIdResponse;
    function BroadcastDelete(const ABroadcastId: string): TBroadcastDeleteResponse;

    //Logs
    function LogRetrieve(const ALogId: string): TLogResponse;
    function LogList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TLogListResponse;

    //API Keys
    function ApiKeyCreate(const AName: string; const APermission: string = ''; const ADomainId: string = ''): TApiKeyCreateResponse;
    function ApiKeyList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TApiKeyListResponse;
    function ApiKeyDelete(const AApiKeyId: string): TApiKeyDeleteResponse;

    //Contacts
    function ContactCreate(AContact: TContactMessage): TContactIdResponse;
    function ContactRetrieve(const AIdOrEmail: string): TContactResponse;
    function ContactList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TContactListResponse;
    function ContactUpdate(const AIdOrEmail: string; AContact: TContactMessage): TContactIdResponse;
    function ContactDelete(const AIdOrEmail: string): TContactDeleteResponse;

    //Segments
    function SegmentCreate(const AName: string): TSegmentResponse;
    function SegmentRetrieve(const ASegmentId: string): TSegmentResponse;
    function SegmentList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TSegmentListResponse;
    function SegmentDelete(const ASegmentId: string): TSegmentDeleteResponse;
    function SegmentContactList(const ASegmentId: string; const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TContactListResponse;

    //Templates
    function TemplateCreate(ATemplate: TTemplateMessage): TTemplateIdResponse;
    function TemplateRetrieve(const AIdOrAlias: string): TTemplateResponse;
    function TemplateList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TTemplateListResponse;
    function TemplateUpdate(const AIdOrAlias: string; ATemplate: TTemplateMessage): TTemplateIdResponse;
    function TemplateDelete(const AIdOrAlias: string): TTemplateDeleteResponse;
    function TemplateDuplicate(const AIdOrAlias: string): TTemplateIdResponse;
    function TemplatePublish(const AIdOrAlias: string): TTemplateIdResponse;

    //Webhooks
    function WebhookCreate(AWebhook: TWebhookMessage): TWebhookResponse;
    function WebhookRetrieve(const AWebhookId: string): TWebhookResponse;
    function WebhookList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TWebhookListResponse;
    function WebhookUpdate(const AWebhookId: string; AWebhook: TWebhookMessage): TWebhookIdResponse;
    function WebhookDelete(const AWebhookId: string): TWebhookDeleteResponse;

    //Automations
    function AutomationCreate(AAutomation: TAutomationMessage): TAutomationIdResponse;
    function AutomationRetrieve(const AAutomationId: string): TAutomationResponse;
    function AutomationList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TAutomationListResponse;
    function AutomationUpdate(const AAutomationId: string; AAutomation: TAutomationMessage): TAutomationIdResponse;
    function AutomationDelete(const AAutomationId: string): TAutomationDeleteResponse;
    function AutomationStop(const AAutomationId: string): TAutomationResponse;
    function AutomationRunRetrieve(const AAutomationId, ARunId: string): TAutomationRunResponse;
    function AutomationRunList(const AAutomationId: string; const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TAutomationRunListResponse;

    //Events
    function EventCreate(AEvent: TEventMessage): TEventIdResponse;
    function EventRetrieve(const AIdOrName: string): TEventResponse;
    function EventList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TEventListResponse;
    function EventUpdate(const AIdOrName, ASchemaJson: string): TEventIdResponse;
    function EventDelete(const AIdOrName: string): TEventDeleteResponse;
    function EventSend(AEvent: TEventSendMessage): TEventSendResponse;

    //Topics
    function TopicCreate(ATopic: TTopicMessage): TTopicIdResponse;
    function TopicRetrieve(const ATopicId: string): TTopicResponse;
    function TopicList(const ALimit: Integer = 0; const AAfter: string = ''; const ABefore: string = ''): TTopicListResponse;
    function TopicUpdate(const ATopicId: string; ATopic: TTopicMessage): TTopicIdResponse;
    function TopicDelete(const ATopicId: string): TTopicDeleteResponse;

    property OnBeforeSendMail: TResendClientSendMailEvent read FOnBeforeSendMail write FOnBeforeSendMail;
    property OnAfterSendMail: TResendClientSendMailAfterEvent read FOnAfterSendMail write FOnAfterSendMail;
    property OnBeforeSendMailBatch: TResendClientSendMailEvent read FOnBeforeSendMailBatch write FOnBeforeSendMailBatch;
    property OnAfterSendMailBatch: TResendClientSendMailAfterEvent read FOnAfterSendMailBatch write FOnAfterSendMailBatch;
    property OnBeforeRequest: TResendClientRequestEvent read GetOnBeforeRequest write SetOnBeforeRequest;
    property OnAfterRequest: TResendClientResponseEvent read GetOnAfterRequest write SetOnAfterRequest;
  end;

implementation

{ TResendHttpClientInterceptor }

constructor TResendHttpClientInterceptor.Create(const AInner: IResendHttpClient; const AOwner: TObject);
begin
  inherited Create;
  FInner := AInner;
  FOwner := AOwner;
end;

procedure TResendHttpClientInterceptor.DoBeforeRequest(const AMethod, AResource, ARequestBody: string);
begin
  if Assigned(FOnBeforeRequest) then
    FOnBeforeRequest(FOwner, AMethod, AResource, ARequestBody);
end;

procedure TResendHttpClientInterceptor.DoAfterRequest(const AMethod, AResource, ARequestBody, AResponseBody: string);
begin
  if Assigned(FOnAfterRequest) then
    FOnAfterRequest(FOwner, AMethod, AResource, ARequestBody, AResponseBody);
end;

function TResendHttpClientInterceptor.Get(const AResource, AApiKey: string): string;
begin
  DoBeforeRequest('GET', AResource, '');
  Result := FInner.Get(AResource, AApiKey);
  DoAfterRequest('GET', AResource, '', Result);
end;

function TResendHttpClientInterceptor.Post(const AResource, AApiKey, AJsonBody: string): string;
begin
  DoBeforeRequest('POST', AResource, AJsonBody);
  Result := FInner.Post(AResource, AApiKey, AJsonBody);
  DoAfterRequest('POST', AResource, AJsonBody, Result);
end;

function TResendHttpClientInterceptor.Patch(const AResource, AApiKey, AJsonBody: string): string;
begin
  DoBeforeRequest('PATCH', AResource, AJsonBody);
  Result := FInner.Patch(AResource, AApiKey, AJsonBody);
  DoAfterRequest('PATCH', AResource, AJsonBody, Result);
end;

function TResendHttpClientInterceptor.Delete(const AResource, AApiKey: string): string;
begin
  DoBeforeRequest('DELETE', AResource, '');
  Result := FInner.Delete(AResource, AApiKey);
  DoAfterRequest('DELETE', AResource, '', Result);
end;

{ TResendClient }

constructor TResendClient.Create(const ApiKey: string; const HttpClient: IResendHttpClient);
var
  LInnerHttpClient: IResendHttpClient;
begin
  FApiKey := ApiKey;
  if Assigned(HttpClient) then
    LInnerHttpClient := HttpClient
  else
    LInnerHttpClient := TResendHttpClient.Create;

  FInterceptor := TResendHttpClientInterceptor.Create(LInnerHttpClient, Self);
  FHttpClient := FInterceptor;
end;

function TResendClient.GetOnBeforeRequest: TResendClientRequestEvent;
begin
  Result := FInterceptor.OnBeforeRequest;
end;

procedure TResendClient.SetOnBeforeRequest(const Value: TResendClientRequestEvent);
begin
  FInterceptor.OnBeforeRequest := Value;
end;

function TResendClient.GetOnAfterRequest: TResendClientResponseEvent;
begin
  Result := FInterceptor.OnAfterRequest;
end;

procedure TResendClient.SetOnAfterRequest(const Value: TResendClientResponseEvent);
begin
  FInterceptor.OnAfterRequest := Value;
end;

function TResendClient.EmailRetrieve(const AEmailId: string): TEmailResponse;
begin
  Result := TEmailResponse.CreateFromJson(FHttpClient.Get('/emails/' + AEmailId, FApiKey));
end;

function TResendClient.EmailList(const ALimit: Integer; const AAfter: string; const ABefore: string): TEmailListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;

    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/emails';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TEmailListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.BatchEmailSend(AEmailMessage: TArray<TEmailMessage>): TObjectList<TEmailResponse>;
var
  ResponseJson: string;
  AJsonBody: TJSONArray;
  I: integer;
  ResponseIndex: Integer;
  Obj: TJSONObject;
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  DataArray: TJSONArray;
  Item: TJSONValue;
  Response: TEmailResponse;
begin
  Result := TObjectList<TEmailResponse>.Create(True);
  try
    if Length(AEmailMessage) = 0 then
      Exit;

    AJsonBody := TJSONArray.Create;
    try
      for I := 0 to Pred(Length(AEmailMessage)) do
      begin
        if Assigned(FOnBeforeSendMailBatch) then
          FOnBeforeSendMailBatch(Self, AEmailMessage[I]);

        Obj := TJSONObject.ParseJSONValue(AEmailMessage[I].ToJson) as TJSONObject;
        AJsonBody.AddElement(Obj);
      end;

      ResponseJson := FHttpClient.Post('/emails/batch', FApiKey, AJsonBody.ToJSON);

      JsonValue := TJSONObject.ParseJSONValue(ResponseJson);
      try
        if not (JsonValue is TJSONObject) then
          raise Exception.CreateFmt('Invalid batch email response: %s', [ResponseJson]);

        JsonObject := TJSONObject(JsonValue);
        DataValue := JsonObject.GetValue('data');
        if not (DataValue is TJSONArray) then
          raise Exception.CreateFmt('Invalid batch email response: %s', [ResponseJson]);

        DataArray := TJSONArray(DataValue);
        if DataArray.Count <> Length(AEmailMessage) then
          raise Exception.CreateFmt('Invalid batch email response count: expected %d, got %d', [Length(AEmailMessage), DataArray.Count]);

        for ResponseIndex := 0 to DataArray.Count - 1 do
        begin
          Item := DataArray.Items[ResponseIndex];
          Response := TEmailResponse.CreateFromJson(Item.ToJSON);
          Result.Add(Response);

          if Assigned(FOnAfterSendMailBatch) then
            FOnAfterSendMailBatch(Self, AEmailMessage[ResponseIndex], Response);
        end;
      finally
        JsonValue.Free;
      end;
    finally
      FreeAndNil(AJsonBody);
    end;
  except
    Result.Free;
    raise;
  end;
end;

procedure TResendClient.DoAfterSendMail(const AEmailMessage: TEmailMessage; const AEmailResponse: TEmailResponse);
begin
  if Assigned(FOnAfterSendMail) then
    FOnAfterSendMail(Self, AEmailMessage, AEmailResponse);
end;

procedure TResendClient.DoBeforeSendMail(const AEmailMessage: TEmailMessage);
begin
  if Assigned(FOnBeforeSendMail) then
    FOnBeforeSendMail(Self, AEmailMessage);
end;

function TResendClient.EmailSend(AEmailMessage: TEmailMessage): TEmailResponse;
var
  ResponseJson: string;
  AJsonBody: string;
begin
  DoBeforeSendMail(AEmailMessage);
  AJsonBody := AEmailMessage.ToJson;
  ResponseJson := FHttpClient.Post('/emails', FApiKey, AJsonBody);

  Result := TEmailResponse.CreateFromJson(ResponseJson);
  DoAfterSendMail(AEmailMessage, Result);
end;

function TResendClient.EmailUpdate(const AEmailId, AScheduledAt: string): TEmailResponse;
var
  Body: TJSONObject;
begin
  Body := TJSONObject.Create;
  try
    Body.AddPair('scheduled_at', AScheduledAt);
    Result := TEmailResponse.CreateFromJson(FHttpClient.Patch('/emails/' + AEmailId, FApiKey, Body.ToJSON));
  finally
    Body.Free;
  end;
end;

function TResendClient.EmailCancel(const AEmailId: string): TEmailResponse;
begin
  Result := TEmailResponse.CreateFromJson(FHttpClient.Post('/emails/' + AEmailId + '/cancel', FApiKey, '{}'));
end;

function TResendClient.AttachmentRetrieve(const AEmailId, AAttachmentId: string): TAttachmentResponse;
begin
  Result := TAttachmentResponse.CreateFromJson(FHttpClient.Get('/emails/' + AEmailId + '/attachments/' + AAttachmentId, FApiKey));
end;

function TResendClient.AttachmentList(const AEmailId: string): TAttachmentListResponse;
begin
  Result := TAttachmentListResponse.CreateFromJson(FHttpClient.Get('/emails/' + AEmailId + '/attachments', FApiKey));
end;

function TResendClient.ReceivedEmailRetrieve(const AEmailId: string; const AHtmlFormat: string): TReceivedEmailResponse;
var
  Resource: string;
begin
  Resource := '/emails/receiving/' + AEmailId;
  if AHtmlFormat <> '' then
    Resource := Resource + '?html_format=' + TNetEncoding.URL.Encode(AHtmlFormat);
  Result := TReceivedEmailResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.ReceivedEmailList(const ALimit: Integer; const AAfter: string; const ABefore: string): TReceivedEmailListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/emails/receiving';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TReceivedEmailListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.ReceivedAttachmentRetrieve(const AEmailId, AAttachmentId: string): TAttachmentResponse;
begin
  Result := TAttachmentResponse.CreateFromJson(
    FHttpClient.Get('/emails/receiving/' + AEmailId + '/attachments/' + AAttachmentId, FApiKey));
end;

function TResendClient.ReceivedAttachmentList(const AEmailId: string): TAttachmentListResponse;
begin
  Result := TAttachmentListResponse.CreateFromJson(
    FHttpClient.Get('/emails/receiving/' + AEmailId + '/attachments', FApiKey));
end;

function TResendClient.BroadcastCreate(ABroadcast: TBroadcastMessage): TBroadcastIdResponse;
begin
  Result := TBroadcastIdResponse.CreateFromJson(
    FHttpClient.Post('/broadcasts', FApiKey, ABroadcast.ToJson));
end;

function TResendClient.BroadcastRetrieve(const ABroadcastId: string): TBroadcastResponse;
begin
  Result := TBroadcastResponse.CreateFromJson(
    FHttpClient.Get('/broadcasts/' + ABroadcastId, FApiKey));
end;

function TResendClient.BroadcastList(const ALimit: Integer; const AAfter: string; const ABefore: string): TBroadcastListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/broadcasts';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TBroadcastListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.BroadcastUpdate(const ABroadcastId: string; ABroadcast: TBroadcastMessage): TBroadcastIdResponse;
begin
  Result := TBroadcastIdResponse.CreateFromJson(
    FHttpClient.Patch('/broadcasts/' + ABroadcastId, FApiKey, ABroadcast.ToJson));
end;

function TResendClient.BroadcastSend(const ABroadcastId: string; const AScheduledAt: string): TBroadcastIdResponse;
var
  Body: TJSONObject;
begin
  Body := TJSONObject.Create;
  try
    if AScheduledAt <> '' then
      Body.AddPair('scheduled_at', AScheduledAt);
    Result := TBroadcastIdResponse.CreateFromJson(
      FHttpClient.Post('/broadcasts/' + ABroadcastId + '/send', FApiKey, Body.ToJSON));
  finally
    Body.Free;
  end;
end;

function TResendClient.BroadcastDelete(const ABroadcastId: string): TBroadcastDeleteResponse;
begin
  Result := TBroadcastDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/broadcasts/' + ABroadcastId, FApiKey));
end;

function TResendClient.LogRetrieve(const ALogId: string): TLogResponse;
begin
  Result := TLogResponse.CreateFromJson(FHttpClient.Get('/logs/' + ALogId, FApiKey));
end;

function TResendClient.ApiKeyCreate(const AName, APermission, ADomainId: string): TApiKeyCreateResponse;
var
  Body: TJSONObject;
begin
  Body := TJSONObject.Create;
  try
    Body.AddPair('name', AName);
    if APermission <> '' then
      Body.AddPair('permission', APermission);
    if ADomainId <> '' then
      Body.AddPair('domain_id', ADomainId);
    Result := TApiKeyCreateResponse.CreateFromJson(
      FHttpClient.Post('/api-keys', FApiKey, Body.ToJSON));
  finally
    Body.Free;
  end;
end;

function TResendClient.ApiKeyList(const ALimit: Integer; const AAfter: string; const ABefore: string): TApiKeyListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/api-keys';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TApiKeyListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.ApiKeyDelete(const AApiKeyId: string): TApiKeyDeleteResponse;
begin
  Result := TApiKeyDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/api-keys/' + AApiKeyId, FApiKey));
end;

function TResendClient.LogList(const ALimit: Integer; const AAfter: string; const ABefore: string): TLogListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/logs';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TLogListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.ContactCreate(AContact: TContactMessage): TContactIdResponse;
begin
  Result := TContactIdResponse.CreateFromJson(
    FHttpClient.Post('/contacts', FApiKey, AContact.ToJson));
end;

function TResendClient.ContactRetrieve(const AIdOrEmail: string): TContactResponse;
begin
  Result := TContactResponse.CreateFromJson(
    FHttpClient.Get('/contacts/' + AIdOrEmail, FApiKey));
end;

function TResendClient.ContactList(const ALimit: Integer; const AAfter: string; const ABefore: string): TContactListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/contacts';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TContactListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.ContactUpdate(const AIdOrEmail: string; AContact: TContactMessage): TContactIdResponse;
begin
  Result := TContactIdResponse.CreateFromJson(
    FHttpClient.Patch('/contacts/' + AIdOrEmail, FApiKey, AContact.ToJson));
end;

function TResendClient.ContactDelete(const AIdOrEmail: string): TContactDeleteResponse;
begin
  Result := TContactDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/contacts/' + AIdOrEmail, FApiKey));
end;

function TResendClient.SegmentCreate(const AName: string): TSegmentResponse;
var
  Body: TJSONObject;
begin
  Body := TJSONObject.Create;
  try
    Body.AddPair('name', AName);
    Result := TSegmentResponse.CreateFromJson(
      FHttpClient.Post('/segments', FApiKey, Body.ToJSON));
  finally
    Body.Free;
  end;
end;

function TResendClient.SegmentRetrieve(const ASegmentId: string): TSegmentResponse;
begin
  Result := TSegmentResponse.CreateFromJson(
    FHttpClient.Get('/segments/' + ASegmentId, FApiKey));
end;

function TResendClient.SegmentList(const ALimit: Integer; const AAfter: string; const ABefore: string): TSegmentListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/segments';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TSegmentListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.SegmentDelete(const ASegmentId: string): TSegmentDeleteResponse;
begin
  Result := TSegmentDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/segments/' + ASegmentId, FApiKey));
end;

function TResendClient.SegmentContactList(const ASegmentId: string; const ALimit: Integer; const AAfter: string; const ABefore: string): TContactListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/segments/' + ASegmentId + '/contacts';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TContactListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.TemplateCreate(ATemplate: TTemplateMessage): TTemplateIdResponse;
begin
  Result := TTemplateIdResponse.CreateFromJson(
    FHttpClient.Post('/templates', FApiKey, ATemplate.ToJson));
end;

function TResendClient.TemplateRetrieve(const AIdOrAlias: string): TTemplateResponse;
begin
  Result := TTemplateResponse.CreateFromJson(
    FHttpClient.Get('/templates/' + AIdOrAlias, FApiKey));
end;

function TResendClient.TemplateList(const ALimit: Integer; const AAfter: string; const ABefore: string): TTemplateListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/templates';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TTemplateListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.TemplateUpdate(const AIdOrAlias: string; ATemplate: TTemplateMessage): TTemplateIdResponse;
begin
  Result := TTemplateIdResponse.CreateFromJson(
    FHttpClient.Patch('/templates/' + AIdOrAlias, FApiKey, ATemplate.ToJson));
end;

function TResendClient.TemplateDelete(const AIdOrAlias: string): TTemplateDeleteResponse;
begin
  Result := TTemplateDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/templates/' + AIdOrAlias, FApiKey));
end;

function TResendClient.TemplateDuplicate(const AIdOrAlias: string): TTemplateIdResponse;
begin
  Result := TTemplateIdResponse.CreateFromJson(
    FHttpClient.Post('/templates/' + AIdOrAlias + '/duplicate', FApiKey, '{}'));
end;

function TResendClient.TemplatePublish(const AIdOrAlias: string): TTemplateIdResponse;
begin
  Result := TTemplateIdResponse.CreateFromJson(
    FHttpClient.Post('/templates/' + AIdOrAlias + '/publish', FApiKey, '{}'));
end;

function TResendClient.WebhookCreate(AWebhook: TWebhookMessage): TWebhookResponse;
begin
  Result := TWebhookResponse.CreateFromJson(
    FHttpClient.Post('/webhooks', FApiKey, AWebhook.ToJson));
end;

function TResendClient.WebhookRetrieve(const AWebhookId: string): TWebhookResponse;
begin
  Result := TWebhookResponse.CreateFromJson(
    FHttpClient.Get('/webhooks/' + AWebhookId, FApiKey));
end;

function TResendClient.WebhookList(const ALimit: Integer; const AAfter: string; const ABefore: string): TWebhookListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/webhooks';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TWebhookListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.WebhookUpdate(const AWebhookId: string; AWebhook: TWebhookMessage): TWebhookIdResponse;
begin
  Result := TWebhookIdResponse.CreateFromJson(
    FHttpClient.Patch('/webhooks/' + AWebhookId, FApiKey, AWebhook.ToJson));
end;

function TResendClient.WebhookDelete(const AWebhookId: string): TWebhookDeleteResponse;
begin
  Result := TWebhookDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/webhooks/' + AWebhookId, FApiKey));
end;

function TResendClient.AutomationCreate(AAutomation: TAutomationMessage): TAutomationIdResponse;
begin
  Result := TAutomationIdResponse.CreateFromJson(
    FHttpClient.Post('/automations', FApiKey, AAutomation.ToJson));
end;

function TResendClient.AutomationRetrieve(const AAutomationId: string): TAutomationResponse;
begin
  Result := TAutomationResponse.CreateFromJson(
    FHttpClient.Get('/automations/' + AAutomationId, FApiKey));
end;

function TResendClient.AutomationList(const ALimit: Integer; const AAfter: string; const ABefore: string): TAutomationListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/automations';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TAutomationListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.AutomationUpdate(const AAutomationId: string; AAutomation: TAutomationMessage): TAutomationIdResponse;
begin
  Result := TAutomationIdResponse.CreateFromJson(
    FHttpClient.Patch('/automations/' + AAutomationId, FApiKey, AAutomation.ToJson));
end;

function TResendClient.AutomationDelete(const AAutomationId: string): TAutomationDeleteResponse;
begin
  Result := TAutomationDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/automations/' + AAutomationId, FApiKey));
end;

function TResendClient.AutomationStop(const AAutomationId: string): TAutomationResponse;
begin
  Result := TAutomationResponse.CreateFromJson(
    FHttpClient.Post('/automations/' + AAutomationId + '/stop', FApiKey, '{}'));
end;

function TResendClient.AutomationRunRetrieve(const AAutomationId, ARunId: string): TAutomationRunResponse;
begin
  Result := TAutomationRunResponse.CreateFromJson(
    FHttpClient.Get('/automations/' + AAutomationId + '/runs/' + ARunId, FApiKey));
end;

function TResendClient.AutomationRunList(const AAutomationId: string; const ALimit: Integer; const AAfter: string; const ABefore: string): TAutomationRunListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/automations/' + AAutomationId + '/runs';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TAutomationRunListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.EventCreate(AEvent: TEventMessage): TEventIdResponse;
begin
  Result := TEventIdResponse.CreateFromJson(
    FHttpClient.Post('/events', FApiKey, AEvent.ToJson));
end;

function TResendClient.EventRetrieve(const AIdOrName: string): TEventResponse;
begin
  Result := TEventResponse.CreateFromJson(
    FHttpClient.Get('/events/' + AIdOrName, FApiKey));
end;

function TResendClient.EventList(const ALimit: Integer; const AAfter: string; const ABefore: string): TEventListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/events';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TEventListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.EventUpdate(const AIdOrName, ASchemaJson: string): TEventIdResponse;
var
  Body: TJSONObject;
  Schema: TJSONValue;
begin
  Body := TJSONObject.Create;
  try
    if ASchemaJson <> '' then
    begin
      Schema := TJSONObject.ParseJSONValue(ASchemaJson);
      if Assigned(Schema) then
        Body.AddPair('schema', Schema)
      else
        Body.AddPair('schema', TJSONNull.Create);
    end
    else
      Body.AddPair('schema', TJSONNull.Create);
    Result := TEventIdResponse.CreateFromJson(
      FHttpClient.Patch('/events/' + AIdOrName, FApiKey, Body.ToJSON));
  finally
    Body.Free;
  end;
end;

function TResendClient.EventDelete(const AIdOrName: string): TEventDeleteResponse;
begin
  Result := TEventDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/events/' + AIdOrName, FApiKey));
end;

function TResendClient.EventSend(AEvent: TEventSendMessage): TEventSendResponse;
begin
  Result := TEventSendResponse.CreateFromJson(
    FHttpClient.Post('/events/send', FApiKey, AEvent.ToJson));
end;

function TResendClient.TopicCreate(ATopic: TTopicMessage): TTopicIdResponse;
begin
  Result := TTopicIdResponse.CreateFromJson(
    FHttpClient.Post('/topics', FApiKey, ATopic.ToJson));
end;

function TResendClient.TopicRetrieve(const ATopicId: string): TTopicResponse;
begin
  Result := TTopicResponse.CreateFromJson(
    FHttpClient.Get('/topics/' + ATopicId, FApiKey));
end;

function TResendClient.TopicList(const ALimit: Integer; const AAfter: string; const ABefore: string): TTopicListResponse;
var
  Resource: string;
  HasQuery: Boolean;

  procedure AddQueryParam(const Name, Value: string);
  begin
    if HasQuery then
      Resource := Resource + '&'
    else
    begin
      Resource := Resource + '?';
      HasQuery := True;
    end;
    Resource := Resource + Name + '=' + TNetEncoding.URL.Encode(Value);
  end;

begin
  if (ALimit <> 0) and ((ALimit < 1) or (ALimit > 100)) then
    raise Exception.Create('limit must be between 1 and 100');

  if (AAfter <> '') and (ABefore <> '') then
    raise Exception.Create('after and before cannot be used together');

  Resource := '/topics';
  HasQuery := False;

  if ALimit > 0 then
    AddQueryParam('limit', ALimit.ToString);

  if AAfter <> '' then
    AddQueryParam('after', AAfter);

  if ABefore <> '' then
    AddQueryParam('before', ABefore);

  Result := TTopicListResponse.CreateFromJson(FHttpClient.Get(Resource, FApiKey));
end;

function TResendClient.TopicUpdate(const ATopicId: string; ATopic: TTopicMessage): TTopicIdResponse;
begin
  Result := TTopicIdResponse.CreateFromJson(
    FHttpClient.Patch('/topics/' + ATopicId, FApiKey, ATopic.ToJson));
end;

function TResendClient.TopicDelete(const ATopicId: string): TTopicDeleteResponse;
begin
  Result := TTopicDeleteResponse.CreateFromJson(
    FHttpClient.Delete('/topics/' + ATopicId, FApiKey));
end;

function TResendHttpClient.Get(const AResource, AApiKey: string): string;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
begin
  Result := '';

  HTTPClient := THTTPClient.Create;
  try
    HTTPClient.CustomHeaders['Authorization'] := 'Bearer ' + AApiKey;
    Response := HTTPClient.Get('https://api.resend.com' + AResource);
    Result := Response.ContentAsString(TEncoding.UTF8);

    if (Response.StatusCode div 100) <> 2 then
      raise Exception.CreateFmt('Error retrieving email. Status: %d - Response: %s', [Response.StatusCode, Result]);
  finally
    HTTPClient.Free;
  end;
end;

function TResendHttpClient.Post(const AResource, AApiKey, AJsonBody: string): string;
var
  HTTPClient: THTTPClient;
  RequestStream: TStringStream;
  Response: IHTTPResponse;
begin
  Result := '';

  HTTPClient := THTTPClient.Create;
  try
    HTTPClient.CustomHeaders['Authorization'] := 'Bearer ' + AApiKey;
    HTTPClient.ContentType := 'application/json';

    RequestStream := TStringStream.Create(AJsonBody, TEncoding.UTF8);
    try
      Response := HTTPClient.Post('https://api.resend.com' + AResource, RequestStream);
      Result := Response.ContentAsString(TEncoding.UTF8);

      if (Response.StatusCode div 100) <> 2 then
        raise Exception.CreateFmt('Error sending email. Status: %d - Response: %s', [Response.StatusCode, Result]);
    finally
      RequestStream.Free;
    end;
  finally
    HTTPClient.Free;
  end;
end;

function TResendHttpClient.Patch(const AResource, AApiKey, AJsonBody: string): string;
var
  HTTPClient: THTTPClient;
  RequestStream: TStringStream;
  Response: IHTTPResponse;
begin
  Result := '';

  HTTPClient := THTTPClient.Create;
  try
    HTTPClient.CustomHeaders['Authorization'] := 'Bearer ' + AApiKey;
    HTTPClient.ContentType := 'application/json';

    RequestStream := TStringStream.Create(AJsonBody, TEncoding.UTF8);
    try
      Response := HTTPClient.Patch('https://api.resend.com' + AResource, RequestStream);
      Result := Response.ContentAsString(TEncoding.UTF8);

      if (Response.StatusCode div 100) <> 2 then
        raise Exception.CreateFmt('Error updating email. Status: %d - Response: %s', [Response.StatusCode, Result]);
    finally
      RequestStream.Free;
    end;
  finally
    HTTPClient.Free;
  end;
end;

function TResendHttpClient.Delete(const AResource, AApiKey: string): string;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
begin
  Result := '';

  HTTPClient := THTTPClient.Create;
  try
    HTTPClient.CustomHeaders['Authorization'] := 'Bearer ' + AApiKey;
    Response := HTTPClient.Delete('https://api.resend.com' + AResource);
    Result := Response.ContentAsString(TEncoding.UTF8);

    if (Response.StatusCode div 100) <> 2 then
      raise Exception.CreateFmt('Error deleting resource. Status: %d - Response: %s', [Response.StatusCode, Result]);
  finally
    HTTPClient.Free;
  end;
end;

end.

