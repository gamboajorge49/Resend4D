unit Resend4D.Types;

interface

uses
  System.SysUtils, System.Generics.Collections, System.JSON, Rest.JSON;

type
  TEmailMessage = class
  private
    FFrom: string;
    FSubject: string;
    FTextBody: string;
    FHtmlBody: string;
    FTo: TArray<string>;

    [JSONMarshalled(False)]
    FHeaders: TDictionary<string, string>;
  public
    constructor Create;
    destructor Destroy; override;

    property From: string read FFrom write FFrom;
    property &To: TArray<string> read FTo write FTo;
    property Subject: string read FSubject write FSubject;
    property HtmlBody: string read FHtmlBody write FHtmlBody;
    property TextBody: string read FTextBody write FTextBody;
    property Headers: TDictionary<string, string> read FHeaders write FHeaders;

    function ToJson: string;
  end;

  TEmailResponse = class
  private
    FObjectType: string;
    FId: string;
    FTo: TArray<string>;
    FFrom: string;
    FCreatedAt: string;
    FSubject: string;
    FHtml: string;
    FText: string;
    FBcc: TArray<string>;
    FCc: TArray<string>;
    FReplyTo: TArray<string>;
    FLastEvent: string;
    FScheduledAt: string;
    FTags: TObjectList<TJSONObject>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property &To: TArray<string> read FTo write FTo;
    property From: string read FFrom write FFrom;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Subject: string read FSubject write FSubject;
    property Html: string read FHtml write FHtml;
    property Text: string read FText write FText;
    property Bcc: TArray<string> read FBcc write FBcc;
    property Cc: TArray<string> read FCc write FCc;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;
    property LastEvent: string read FLastEvent write FLastEvent;
    property ScheduledAt: string read FScheduledAt write FScheduledAt;
    property Tags: TObjectList<TJSONObject> read FTags;

    class function CreateFromJson(AJson: string): TEmailResponse;
  end;

  TEmailListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TEmailResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TEmailResponse> read FData;

    class function CreateFromJson(AJson: string): TEmailListResponse;
  end;

  TAttachmentResponse = class
  private
    FObjectType: string;
    FId: string;
    FFilename: string;
    FSize: Integer;
    FContentType: string;
    FContentDisposition: string;
    FContentId: string;
    FDownloadUrl: string;
    FExpiresAt: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Filename: string read FFilename write FFilename;
    property Size: Integer read FSize write FSize;
    property ContentType: string read FContentType write FContentType;
    property ContentDisposition: string read FContentDisposition write FContentDisposition;
    property ContentId: string read FContentId write FContentId;
    property DownloadUrl: string read FDownloadUrl write FDownloadUrl;
    property ExpiresAt: string read FExpiresAt write FExpiresAt;

    class function CreateFromJson(AJson: string): TAttachmentResponse;
  end;

  TAttachmentListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TAttachmentResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TAttachmentResponse> read FData;

    class function CreateFromJson(AJson: string): TAttachmentListResponse;
  end;

  TReceivedEmailRaw = class
  private
    FDownloadUrl: string;
    FExpiresAt: string;
  public
    property DownloadUrl: string read FDownloadUrl write FDownloadUrl;
    property ExpiresAt: string read FExpiresAt write FExpiresAt;
  end;

  TReceivedEmailResponse = class
  private
    FObjectType: string;
    FId: string;
    FTo: TArray<string>;
    FFrom: string;
    FCreatedAt: string;
    FSubject: string;
    FHtml: string;
    FHtmlFormat: string;
    FText: string;
    FHeaders: TDictionary<string, string>;
    FBcc: TArray<string>;
    FCc: TArray<string>;
    FReplyTo: TArray<string>;
    FReceivedFor: TArray<string>;
    FMessageId: string;
    FRaw: TReceivedEmailRaw;
    FAttachments: TObjectList<TAttachmentResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property &To: TArray<string> read FTo write FTo;
    property From: string read FFrom write FFrom;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Subject: string read FSubject write FSubject;
    property Html: string read FHtml write FHtml;
    property HtmlFormat: string read FHtmlFormat write FHtmlFormat;
    property Text: string read FText write FText;
    property Headers: TDictionary<string, string> read FHeaders;
    property Bcc: TArray<string> read FBcc write FBcc;
    property Cc: TArray<string> read FCc write FCc;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;
    property ReceivedFor: TArray<string> read FReceivedFor write FReceivedFor;
    property MessageId: string read FMessageId write FMessageId;
    property Raw: TReceivedEmailRaw read FRaw;
    property Attachments: TObjectList<TAttachmentResponse> read FAttachments;

    class function CreateFromJson(AJson: string): TReceivedEmailResponse;
  end;

  TReceivedEmailListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TReceivedEmailResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TReceivedEmailResponse> read FData;

    class function CreateFromJson(AJson: string): TReceivedEmailListResponse;
  end;

  TBroadcastMessage = class
  private
    FSegmentId: string;
    FFrom: string;
    FSubject: string;
    FReplyTo: TArray<string>;
    FHtml: string;
    FText: string;
    FName: string;
    FTopicId: string;
    FSend: Boolean;
    FScheduledAt: string;
  public
    property SegmentId: string read FSegmentId write FSegmentId;
    property From: string read FFrom write FFrom;
    property Subject: string read FSubject write FSubject;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;
    property Html: string read FHtml write FHtml;
    property Text: string read FText write FText;
    property Name: string read FName write FName;
    property TopicId: string read FTopicId write FTopicId;
    property Send: Boolean read FSend write FSend;
    property ScheduledAt: string read FScheduledAt write FScheduledAt;

    function ToJson: string;
  end;

  TBroadcastIdResponse = class
  private
    FId: string;
  public
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TBroadcastIdResponse;
  end;

  TBroadcastResponse = class
  private
    FObjectType: string;
    FId: string;
    FName: string;
    FAudienceId: string;
    FSegmentId: string;
    FFrom: string;
    FSubject: string;
    FReplyTo: TArray<string>;
    FPreviewText: string;
    FHtml: string;
    FText: string;
    FStatus: string;
    FCreatedAt: string;
    FScheduledAt: string;
    FSentAt: string;
    FTopicId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property AudienceId: string read FAudienceId write FAudienceId;
    property SegmentId: string read FSegmentId write FSegmentId;
    property From: string read FFrom write FFrom;
    property Subject: string read FSubject write FSubject;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;
    property PreviewText: string read FPreviewText write FPreviewText;
    property Html: string read FHtml write FHtml;
    property Text: string read FText write FText;
    property Status: string read FStatus write FStatus;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property ScheduledAt: string read FScheduledAt write FScheduledAt;
    property SentAt: string read FSentAt write FSentAt;
    property TopicId: string read FTopicId write FTopicId;

    class function CreateFromJson(AJson: string): TBroadcastResponse;
  end;

  TBroadcastDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TBroadcastDeleteResponse;
  end;

  TBroadcastListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TBroadcastResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TBroadcastResponse> read FData;

    class function CreateFromJson(AJson: string): TBroadcastListResponse;
  end;

  TLogResponse = class
  private
    FObjectType: string;
    FId: string;
    FCreatedAt: string;
    FEndpoint: string;
    FMethod: string;
    FResponseStatus: Integer;
    FUserAgent: string;
    FRequestBody: TJSONObject;
    FResponseBody: TJSONObject;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Endpoint: string read FEndpoint write FEndpoint;
    property Method: string read FMethod write FMethod;
    property ResponseStatus: Integer read FResponseStatus write FResponseStatus;
    property UserAgent: string read FUserAgent write FUserAgent;
    property RequestBody: TJSONObject read FRequestBody;
    property ResponseBody: TJSONObject read FResponseBody;

    class function CreateFromJson(AJson: string): TLogResponse;
  end;

  TLogListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TLogResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TLogResponse> read FData;

    class function CreateFromJson(AJson: string): TLogListResponse;
  end;

  TApiKeyCreateResponse = class
  private
    FObjectType: string;
    FId: string;
    FToken: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Token: string read FToken write FToken;

    class function CreateFromJson(AJson: string): TApiKeyCreateResponse;
  end;

  TApiKeyDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TApiKeyDeleteResponse;
  end;

  TApiKeyResponse = class
  private
    FId: string;
    FName: string;
    FCreatedAt: string;
    FLastUsedAt: string;
  public
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property LastUsedAt: string read FLastUsedAt write FLastUsedAt;

    class function CreateFromJson(AJson: string): TApiKeyResponse;
  end;

  TApiKeyListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TApiKeyResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TApiKeyResponse> read FData;

    class function CreateFromJson(AJson: string): TApiKeyListResponse;
  end;

  TContactMessage = class
  private
    FEmail: string;
    FFirstName: string;
    FLastName: string;
    FUnsubscribed: Boolean;
  public
    property Email: string read FEmail write FEmail;
    property FirstName: string read FFirstName write FFirstName;
    property LastName: string read FLastName write FLastName;
    property Unsubscribed: Boolean read FUnsubscribed write FUnsubscribed;

    function ToJson: string;
  end;

  TContactIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TContactIdResponse;
  end;

  TContactResponse = class
  private
    FObjectType: string;
    FId: string;
    FEmail: string;
    FFirstName: string;
    FLastName: string;
    FCreatedAt: string;
    FUnsubscribed: Boolean;
    FProperties: TJSONObject;
  public
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Email: string read FEmail write FEmail;
    property FirstName: string read FFirstName write FFirstName;
    property LastName: string read FLastName write FLastName;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Unsubscribed: Boolean read FUnsubscribed write FUnsubscribed;
    property Properties: TJSONObject read FProperties;

    class function CreateFromJson(AJson: string): TContactResponse;
  end;

  TContactDeleteResponse = class
  private
    FObjectType: string;
    FContact: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Contact: string read FContact write FContact;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TContactDeleteResponse;
  end;

  TContactListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TContactResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TContactResponse> read FData;

    class function CreateFromJson(AJson: string): TContactListResponse;
  end;

  TSegmentResponse = class
  private
    FObjectType: string;
    FId: string;
    FName: string;
    FCreatedAt: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property CreatedAt: string read FCreatedAt write FCreatedAt;

    class function CreateFromJson(AJson: string): TSegmentResponse;
  end;

  TSegmentDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TSegmentDeleteResponse;
  end;

  TSegmentListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TSegmentResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TSegmentResponse> read FData;

    class function CreateFromJson(AJson: string): TSegmentListResponse;
  end;

  TTemplateMessage = class
  private
    FName: string;
    FHtml: string;
    FAlias: string;
    FFrom: string;
    FSubject: string;
    FText: string;
    FReplyTo: TArray<string>;
  public
    property Name: string read FName write FName;
    property Html: string read FHtml write FHtml;
    property Alias: string read FAlias write FAlias;
    property From: string read FFrom write FFrom;
    property Subject: string read FSubject write FSubject;
    property Text: string read FText write FText;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;

    function ToJson: string;
  end;

  TTemplateIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TTemplateIdResponse;
  end;

  TTemplateResponse = class
  private
    FObjectType: string;
    FId: string;
    FCurrentVersionId: string;
    FAlias: string;
    FName: string;
    FCreatedAt: string;
    FUpdatedAt: string;
    FStatus: string;
    FPublishedAt: string;
    FFrom: string;
    FSubject: string;
    FReplyTo: TArray<string>;
    FHtml: string;
    FText: string;
    FHasUnpublishedVersions: Boolean;
    FVariables: TObjectList<TJSONObject>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property CurrentVersionId: string read FCurrentVersionId write FCurrentVersionId;
    property Alias: string read FAlias write FAlias;
    property Name: string read FName write FName;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property UpdatedAt: string read FUpdatedAt write FUpdatedAt;
    property Status: string read FStatus write FStatus;
    property PublishedAt: string read FPublishedAt write FPublishedAt;
    property From: string read FFrom write FFrom;
    property Subject: string read FSubject write FSubject;
    property ReplyTo: TArray<string> read FReplyTo write FReplyTo;
    property Html: string read FHtml write FHtml;
    property Text: string read FText write FText;
    property HasUnpublishedVersions: Boolean read FHasUnpublishedVersions write FHasUnpublishedVersions;
    property Variables: TObjectList<TJSONObject> read FVariables;

    class function CreateFromJson(AJson: string): TTemplateResponse;
  end;

  TTemplateDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TTemplateDeleteResponse;
  end;

  TTemplateListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TTemplateResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TTemplateResponse> read FData;

    class function CreateFromJson(AJson: string): TTemplateListResponse;
  end;

  TWebhookMessage = class
  private
    FEndpoint: string;
    FEvents: TArray<string>;
    FStatus: string;
  public
    property Endpoint: string read FEndpoint write FEndpoint;
    property Events: TArray<string> read FEvents write FEvents;
    property Status: string read FStatus write FStatus;

    function ToJson: string;
  end;

  TWebhookResponse = class
  private
    FObjectType: string;
    FId: string;
    FCreatedAt: string;
    FStatus: string;
    FEndpoint: string;
    FEvents: TArray<string>;
    FSigningSecret: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Status: string read FStatus write FStatus;
    property Endpoint: string read FEndpoint write FEndpoint;
    property Events: TArray<string> read FEvents write FEvents;
    property SigningSecret: string read FSigningSecret write FSigningSecret;

    class function CreateFromJson(AJson: string): TWebhookResponse;
  end;

  TWebhookIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TWebhookIdResponse;
  end;

  TWebhookDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TWebhookDeleteResponse;
  end;

  TWebhookListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TWebhookResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TWebhookResponse> read FData;

    class function CreateFromJson(AJson: string): TWebhookListResponse;
  end;

  TAutomationMessage = class
  private
    FName: string;
    FStatus: string;
    FStepsJson: string;
    FConnectionsJson: string;
  public
    property Name: string read FName write FName;
    property Status: string read FStatus write FStatus;
    // Raw JSON array text for the automation graph (advanced use).
    property StepsJson: string read FStepsJson write FStepsJson;
    property ConnectionsJson: string read FConnectionsJson write FConnectionsJson;

    function ToJson: string;
  end;

  TAutomationIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TAutomationIdResponse;
  end;

  TAutomationResponse = class
  private
    FObjectType: string;
    FId: string;
    FName: string;
    FStatus: string;
    FCreatedAt: string;
    FUpdatedAt: string;
    FSteps: TObjectList<TJSONObject>;
    FConnections: TObjectList<TJSONObject>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property Status: string read FStatus write FStatus;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property UpdatedAt: string read FUpdatedAt write FUpdatedAt;
    property Steps: TObjectList<TJSONObject> read FSteps;
    property Connections: TObjectList<TJSONObject> read FConnections;

    class function CreateFromJson(AJson: string): TAutomationResponse;
  end;

  TAutomationDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TAutomationDeleteResponse;
  end;

  TAutomationListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TAutomationResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TAutomationResponse> read FData;

    class function CreateFromJson(AJson: string): TAutomationListResponse;
  end;

  TAutomationRunResponse = class
  private
    FObjectType: string;
    FId: string;
    FStatus: string;
    FStartedAt: string;
    FCompletedAt: string;
    FCreatedAt: string;
    FSteps: TObjectList<TJSONObject>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Status: string read FStatus write FStatus;
    property StartedAt: string read FStartedAt write FStartedAt;
    property CompletedAt: string read FCompletedAt write FCompletedAt;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property Steps: TObjectList<TJSONObject> read FSteps;

    class function CreateFromJson(AJson: string): TAutomationRunResponse;
  end;

  TAutomationRunListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TAutomationRunResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TAutomationRunResponse> read FData;

    class function CreateFromJson(AJson: string): TAutomationRunListResponse;
  end;

  TEventMessage = class
  private
    FName: string;
    FSchemaJson: string;
  public
    property Name: string read FName write FName;
    // Raw JSON object text for the event schema (flat key/type pairs).
    property SchemaJson: string read FSchemaJson write FSchemaJson;

    function ToJson: string;
  end;

  TEventSendMessage = class
  private
    FEvent: string;
    FContactId: string;
    FEmail: string;
    FPayloadJson: string;
  public
    property Event: string read FEvent write FEvent;
    property ContactId: string read FContactId write FContactId;
    property Email: string read FEmail write FEmail;
    // Raw JSON object text for the event payload.
    property PayloadJson: string read FPayloadJson write FPayloadJson;

    function ToJson: string;
  end;

  TEventIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TEventIdResponse;
  end;

  TEventResponse = class
  private
    FObjectType: string;
    FId: string;
    FName: string;
    FCreatedAt: string;
    FUpdatedAt: string;
    FSchema: TJSONObject;
  public
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property CreatedAt: string read FCreatedAt write FCreatedAt;
    property UpdatedAt: string read FUpdatedAt write FUpdatedAt;
    property Schema: TJSONObject read FSchema;

    class function CreateFromJson(AJson: string): TEventResponse;
  end;

  TEventDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TEventDeleteResponse;
  end;

  TEventSendResponse = class
  private
    FObjectType: string;
    FEvent: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Event: string read FEvent write FEvent;

    class function CreateFromJson(AJson: string): TEventSendResponse;
  end;

  TEventListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TEventResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TEventResponse> read FData;

    class function CreateFromJson(AJson: string): TEventListResponse;
  end;

  TTopicMessage = class
  private
    FName: string;
    FDescription: string;
    FDefaultSubscription: string;
    FVisibility: string;
  public
    property Name: string read FName write FName;
    property Description: string read FDescription write FDescription;
    property DefaultSubscription: string read FDefaultSubscription write FDefaultSubscription;
    property Visibility: string read FVisibility write FVisibility;

    function ToJson: string;
  end;

  TTopicIdResponse = class
  private
    FObjectType: string;
    FId: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;

    class function CreateFromJson(AJson: string): TTopicIdResponse;
  end;

  TTopicResponse = class
  private
    FObjectType: string;
    FId: string;
    FName: string;
    FDescription: string;
    FDefaultSubscription: string;
    FVisibility: string;
    FCreatedAt: string;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Name: string read FName write FName;
    property Description: string read FDescription write FDescription;
    property DefaultSubscription: string read FDefaultSubscription write FDefaultSubscription;
    property Visibility: string read FVisibility write FVisibility;
    property CreatedAt: string read FCreatedAt write FCreatedAt;

    class function CreateFromJson(AJson: string): TTopicResponse;
  end;

  TTopicDeleteResponse = class
  private
    FObjectType: string;
    FId: string;
    FDeleted: Boolean;
  public
    property ObjectType: string read FObjectType write FObjectType;
    property Id: string read FId write FId;
    property Deleted: Boolean read FDeleted write FDeleted;

    class function CreateFromJson(AJson: string): TTopicDeleteResponse;
  end;

  TTopicListResponse = class
  private
    FObjectType: string;
    FHasMore: Boolean;
    FData: TObjectList<TTopicResponse>;
  public
    constructor Create;
    destructor Destroy; override;

    property ObjectType: string read FObjectType write FObjectType;
    property HasMore: Boolean read FHasMore write FHasMore;
    property Data: TObjectList<TTopicResponse> read FData;

    class function CreateFromJson(AJson: string): TTopicListResponse;
  end;

implementation

{ TEmailMessage }

constructor TEmailMessage.Create;
begin
  FHeaders := TDictionary<string, string>.Create;
end;

destructor TEmailMessage.Destroy;
begin
  FreeAndNil(FHeaders);
  inherited;
end;

function TEmailMessage.ToJson: string;
var
  LJson: TJSONObject;
  LJsonTo: TJSONArray;
  LEmail: string;
begin
  LJson := TJSONObject.Create;
  try
    LJson.AddPair('from', FFrom);
    LJson.AddPair('subject', FSubject);
    if FTextBody <> '' then
      LJson.AddPair('text', FTextBody);
    LJson.AddPair('html', FHtmlBody);

    LJsonTo := TJSONArray.Create;
    for LEmail in FTo do
      LJsonTo.Add(LEmail);
    LJson.AddPair('to', LJsonTo);

    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TEmailResponse }

constructor TEmailResponse.Create;
begin
  FTags := TObjectList<TJSONObject>.Create(True);
end;

destructor TEmailResponse.Destroy;
begin
  FreeAndNil(FTags);
  inherited;
end;

class function TEmailResponse.CreateFromJson(AJson: string): TEmailResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  TagsValue: TJSONValue;
  TagItem: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetStringArrayField(const Name: string): TArray<string>;
  var
    ArrayValue: TJSONValue;
    ArrayItem: TJSONValue;
    Index: Integer;
  begin
    SetLength(Result, 0);
    ArrayValue := JsonObject.GetValue(Name);
    if ArrayValue is TJSONArray then
    begin
      SetLength(Result, TJSONArray(ArrayValue).Count);
      Index := 0;
      for ArrayItem in TJSONArray(ArrayValue) do
      begin
        Result[Index] := ArrayItem.Value;
        Inc(Index);
      end;
    end;
  end;
begin
  Result := TEmailResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid email response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FFrom := GetStringField('from');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FSubject := GetStringField('subject');
    Result.FHtml := GetStringField('html');
    Result.FText := GetStringField('text');
    Result.FLastEvent := GetStringField('last_event');
    Result.FScheduledAt := GetStringField('scheduled_at');
    Result.FTo := GetStringArrayField('to');
    Result.FBcc := GetStringArrayField('bcc');
    Result.FCc := GetStringArrayField('cc');
    Result.FReplyTo := GetStringArrayField('reply_to');

    TagsValue := JsonObject.GetValue('tags');
    if TagsValue is TJSONArray then
      for TagItem in TJSONArray(TagsValue) do
        if TagItem is TJSONObject then
          Result.FTags.Add(TJSONObject.ParseJSONValue(TagItem.ToJSON) as TJSONObject);
  finally
    JsonValue.Free;
  end;
end;

{ TEmailListResponse }

constructor TEmailListResponse.Create;
begin
  FData := TObjectList<TEmailResponse>.Create(True);
end;

destructor TEmailListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TEmailListResponse.CreateFromJson(AJson: string): TEmailListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TEmailListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid email list response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');

    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TEmailResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TAttachmentResponse }

class function TAttachmentResponse.CreateFromJson(AJson: string): TAttachmentResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetIntField(const Name: string): Integer;
  var
    Value: TJSONValue;
  begin
    Result := 0;
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := StrToIntDef(Value.Value, 0);
  end;
begin
  Result := TAttachmentResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid attachment response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FFilename := GetStringField('filename');
    Result.FSize := GetIntField('size');
    Result.FContentType := GetStringField('content_type');
    Result.FContentDisposition := GetStringField('content_disposition');
    Result.FContentId := GetStringField('content_id');
    Result.FDownloadUrl := GetStringField('download_url');
    Result.FExpiresAt := GetStringField('expires_at');
  finally
    JsonValue.Free;
  end;
end;

{ TAttachmentListResponse }

constructor TAttachmentListResponse.Create;
begin
  FData := TObjectList<TAttachmentResponse>.Create(True);
end;

destructor TAttachmentListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TAttachmentListResponse.CreateFromJson(AJson: string): TAttachmentListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TAttachmentListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid attachment list response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');

    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TAttachmentResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TReceivedEmailResponse }

constructor TReceivedEmailResponse.Create;
begin
  FHeaders := TDictionary<string, string>.Create;
  FAttachments := TObjectList<TAttachmentResponse>.Create(True);
end;

destructor TReceivedEmailResponse.Destroy;
begin
  FreeAndNil(FHeaders);
  FreeAndNil(FRaw);
  FreeAndNil(FAttachments);
  inherited;
end;

class function TReceivedEmailResponse.CreateFromJson(AJson: string): TReceivedEmailResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  RawValue: TJSONValue;
  RawObject: TJSONObject;
  AttachmentsValue: TJSONValue;
  AttachItem: TJSONValue;
  HeadersValue: TJSONValue;
  HeaderPair: TJSONPair;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetStringArrayField(const Name: string): TArray<string>;
  var
    ArrayValue: TJSONValue;
    ArrayItem: TJSONValue;
    Index: Integer;
  begin
    SetLength(Result, 0);
    ArrayValue := JsonObject.GetValue(Name);
    if ArrayValue is TJSONArray then
    begin
      SetLength(Result, TJSONArray(ArrayValue).Count);
      Index := 0;
      for ArrayItem in TJSONArray(ArrayValue) do
      begin
        Result[Index] := ArrayItem.Value;
        Inc(Index);
      end;
    end;
  end;
begin
  Result := TReceivedEmailResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid received email response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FFrom := GetStringField('from');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FSubject := GetStringField('subject');
    Result.FHtml := GetStringField('html');
    Result.FHtmlFormat := GetStringField('html_format');
    Result.FText := GetStringField('text');
    Result.FMessageId := GetStringField('message_id');
    Result.FTo := GetStringArrayField('to');
    Result.FBcc := GetStringArrayField('bcc');
    Result.FCc := GetStringArrayField('cc');
    Result.FReplyTo := GetStringArrayField('reply_to');
    Result.FReceivedFor := GetStringArrayField('received_for');

    HeadersValue := JsonObject.GetValue('headers');
    if HeadersValue is TJSONObject then
      for HeaderPair in TJSONObject(HeadersValue) do
        Result.FHeaders.Add(HeaderPair.JsonString.Value, HeaderPair.JsonValue.Value);

    RawValue := JsonObject.GetValue('raw');
    if RawValue is TJSONObject then
    begin
      RawObject := TJSONObject(RawValue);
      Result.FRaw := TReceivedEmailRaw.Create;
      if Assigned(RawObject.GetValue('download_url')) and
         not (RawObject.GetValue('download_url') is TJSONNull) then
        Result.FRaw.FDownloadUrl := RawObject.GetValue('download_url').Value;
      if Assigned(RawObject.GetValue('expires_at')) and
         not (RawObject.GetValue('expires_at') is TJSONNull) then
        Result.FRaw.FExpiresAt := RawObject.GetValue('expires_at').Value;
    end;

    AttachmentsValue := JsonObject.GetValue('attachments');
    if AttachmentsValue is TJSONArray then
      for AttachItem in TJSONArray(AttachmentsValue) do
        if AttachItem is TJSONObject then
          Result.FAttachments.Add(TAttachmentResponse.CreateFromJson(AttachItem.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TReceivedEmailListResponse }

constructor TReceivedEmailListResponse.Create;
begin
  FData := TObjectList<TReceivedEmailResponse>.Create(True);
end;

destructor TReceivedEmailListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TReceivedEmailListResponse.CreateFromJson(AJson: string): TReceivedEmailListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TReceivedEmailListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid received email list response: %s', [AJson]);

    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');

    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TReceivedEmailResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TBroadcastMessage }

function TBroadcastMessage.ToJson: string;
var
  LJson: TJSONObject;
  LJsonReplyTo: TJSONArray;
  LEmail: string;
begin
  LJson := TJSONObject.Create;
  try
    if FSegmentId <> '' then
      LJson.AddPair('segment_id', FSegmentId);
    if FFrom <> '' then
      LJson.AddPair('from', FFrom);
    if FSubject <> '' then
      LJson.AddPair('subject', FSubject);
    if FHtml <> '' then
      LJson.AddPair('html', FHtml);
    if FText <> '' then
      LJson.AddPair('text', FText);
    if FName <> '' then
      LJson.AddPair('name', FName);
    if FTopicId <> '' then
      LJson.AddPair('topic_id', FTopicId);
    if Length(FReplyTo) > 0 then
    begin
      LJsonReplyTo := TJSONArray.Create;
      for LEmail in FReplyTo do
        LJsonReplyTo.Add(LEmail);
      LJson.AddPair('reply_to', LJsonReplyTo);
    end;
    if FSend then
      LJson.AddPair('send', TJSONBool.Create(True));
    if FScheduledAt <> '' then
      LJson.AddPair('scheduled_at', FScheduledAt);
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TBroadcastIdResponse }

class function TBroadcastIdResponse.CreateFromJson(AJson: string): TBroadcastIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TBroadcastIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid broadcast response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TBroadcastResponse }

class function TBroadcastResponse.CreateFromJson(AJson: string): TBroadcastResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetStringArrayField(const Name: string): TArray<string>;
  var
    ArrayValue: TJSONValue;
    ArrayItem: TJSONValue;
    Index: Integer;
  begin
    SetLength(Result, 0);
    ArrayValue := JsonObject.GetValue(Name);
    if ArrayValue is TJSONArray then
    begin
      SetLength(Result, TJSONArray(ArrayValue).Count);
      Index := 0;
      for ArrayItem in TJSONArray(ArrayValue) do
      begin
        Result[Index] := ArrayItem.Value;
        Inc(Index);
      end;
    end;
  end;
begin
  Result := TBroadcastResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid broadcast response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FAudienceId := GetStringField('audience_id');
    Result.FSegmentId := GetStringField('segment_id');
    Result.FFrom := GetStringField('from');
    Result.FSubject := GetStringField('subject');
    Result.FPreviewText := GetStringField('preview_text');
    Result.FHtml := GetStringField('html');
    Result.FText := GetStringField('text');
    Result.FStatus := GetStringField('status');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FScheduledAt := GetStringField('scheduled_at');
    Result.FSentAt := GetStringField('sent_at');
    Result.FTopicId := GetStringField('topic_id');
    Result.FReplyTo := GetStringArrayField('reply_to');
  finally
    JsonValue.Free;
  end;
end;

{ TBroadcastDeleteResponse }

class function TBroadcastDeleteResponse.CreateFromJson(AJson: string): TBroadcastDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TBroadcastDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid broadcast delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TBroadcastListResponse }

constructor TBroadcastListResponse.Create;
begin
  FData := TObjectList<TBroadcastResponse>.Create(True);
end;

destructor TBroadcastListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TBroadcastListResponse.CreateFromJson(AJson: string): TBroadcastListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TBroadcastListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid broadcast list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TBroadcastResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TLogResponse }

constructor TLogResponse.Create;
begin
end;

destructor TLogResponse.Destroy;
begin
  FreeAndNil(FRequestBody);
  FreeAndNil(FResponseBody);
  inherited;
end;

class function TLogResponse.CreateFromJson(AJson: string): TLogResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  BodyValue: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetIntField(const Name: string): Integer;
  var
    Value: TJSONValue;
  begin
    Result := 0;
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := StrToIntDef(Value.Value, 0);
  end;
begin
  Result := TLogResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid log response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FEndpoint := GetStringField('endpoint');
    Result.FMethod := GetStringField('method');
    Result.FResponseStatus := GetIntField('response_status');
    Result.FUserAgent := GetStringField('user_agent');

    BodyValue := JsonObject.GetValue('request_body');
    if BodyValue is TJSONObject then
      Result.FRequestBody := TJSONObject.ParseJSONValue(BodyValue.ToJSON) as TJSONObject;

    BodyValue := JsonObject.GetValue('response_body');
    if BodyValue is TJSONObject then
      Result.FResponseBody := TJSONObject.ParseJSONValue(BodyValue.ToJSON) as TJSONObject;
  finally
    JsonValue.Free;
  end;
end;

{ TLogListResponse }

constructor TLogListResponse.Create;
begin
  FData := TObjectList<TLogResponse>.Create(True);
end;

destructor TLogListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TLogListResponse.CreateFromJson(AJson: string): TLogListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TLogListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid log list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TLogResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TApiKeyCreateResponse }

class function TApiKeyCreateResponse.CreateFromJson(AJson: string): TApiKeyCreateResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TApiKeyCreateResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid API key create response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('token')) then
      Result.FToken := JsonObject.GetValue('token').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TApiKeyDeleteResponse }

class function TApiKeyDeleteResponse.CreateFromJson(AJson: string): TApiKeyDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TApiKeyDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid API key delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TApiKeyResponse }

class function TApiKeyResponse.CreateFromJson(AJson: string): TApiKeyResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TApiKeyResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid API key response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FLastUsedAt := GetStringField('last_used_at');
  finally
    JsonValue.Free;
  end;
end;

{ TApiKeyListResponse }

constructor TApiKeyListResponse.Create;
begin
  FData := TObjectList<TApiKeyResponse>.Create(True);
end;

destructor TApiKeyListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TApiKeyListResponse.CreateFromJson(AJson: string): TApiKeyListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TApiKeyListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid API key list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TApiKeyResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TContactMessage }

function TContactMessage.ToJson: string;
var
  LJson: TJSONObject;
begin
  LJson := TJSONObject.Create;
  try
    if FEmail <> '' then
      LJson.AddPair('email', FEmail);
    if FFirstName <> '' then
      LJson.AddPair('first_name', FFirstName);
    if FLastName <> '' then
      LJson.AddPair('last_name', FLastName);
    LJson.AddPair('unsubscribed', TJSONBool.Create(FUnsubscribed));
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TContactIdResponse }

class function TContactIdResponse.CreateFromJson(AJson: string): TContactIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TContactIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid contact response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TContactResponse }

destructor TContactResponse.Destroy;
begin
  FreeAndNil(FProperties);
  inherited;
end;

class function TContactResponse.CreateFromJson(AJson: string): TContactResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  PropertiesValue: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TContactResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid contact response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FEmail := GetStringField('email');
    Result.FFirstName := GetStringField('first_name');
    Result.FLastName := GetStringField('last_name');
    Result.FCreatedAt := GetStringField('created_at');
    if Assigned(JsonObject.GetValue('unsubscribed')) then
      Result.FUnsubscribed := SameText(JsonObject.GetValue('unsubscribed').Value, 'true');

    PropertiesValue := JsonObject.GetValue('properties');
    if PropertiesValue is TJSONObject then
      Result.FProperties := TJSONObject.ParseJSONValue(PropertiesValue.ToJSON) as TJSONObject;
  finally
    JsonValue.Free;
  end;
end;

{ TContactDeleteResponse }

class function TContactDeleteResponse.CreateFromJson(AJson: string): TContactDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TContactDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid contact delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('contact')) then
      Result.FContact := JsonObject.GetValue('contact').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TContactListResponse }

constructor TContactListResponse.Create;
begin
  FData := TObjectList<TContactResponse>.Create(True);
end;

destructor TContactListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TContactListResponse.CreateFromJson(AJson: string): TContactListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TContactListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid contact list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TContactResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TSegmentResponse }

class function TSegmentResponse.CreateFromJson(AJson: string): TSegmentResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TSegmentResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid segment response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FCreatedAt := GetStringField('created_at');
  finally
    JsonValue.Free;
  end;
end;

{ TSegmentDeleteResponse }

class function TSegmentDeleteResponse.CreateFromJson(AJson: string): TSegmentDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TSegmentDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid segment delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TSegmentListResponse }

constructor TSegmentListResponse.Create;
begin
  FData := TObjectList<TSegmentResponse>.Create(True);
end;

destructor TSegmentListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TSegmentListResponse.CreateFromJson(AJson: string): TSegmentListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TSegmentListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid segment list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TSegmentResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TTemplateMessage }

function TTemplateMessage.ToJson: string;
var
  LJson: TJSONObject;
  LJsonReplyTo: TJSONArray;
  LEmail: string;
begin
  LJson := TJSONObject.Create;
  try
    if FName <> '' then
      LJson.AddPair('name', FName);
    if FHtml <> '' then
      LJson.AddPair('html', FHtml);
    if FAlias <> '' then
      LJson.AddPair('alias', FAlias);
    if FFrom <> '' then
      LJson.AddPair('from', FFrom);
    if FSubject <> '' then
      LJson.AddPair('subject', FSubject);
    if FText <> '' then
      LJson.AddPair('text', FText);
    if Length(FReplyTo) > 0 then
    begin
      LJsonReplyTo := TJSONArray.Create;
      for LEmail in FReplyTo do
        LJsonReplyTo.Add(LEmail);
      LJson.AddPair('reply_to', LJsonReplyTo);
    end;
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TTemplateIdResponse }

class function TTemplateIdResponse.CreateFromJson(AJson: string): TTemplateIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TTemplateIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid template response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TTemplateResponse }

constructor TTemplateResponse.Create;
begin
  FVariables := TObjectList<TJSONObject>.Create(True);
end;

destructor TTemplateResponse.Destroy;
begin
  FreeAndNil(FVariables);
  inherited;
end;

class function TTemplateResponse.CreateFromJson(AJson: string): TTemplateResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  VariablesValue: TJSONValue;
  VarItem: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetStringArrayField(const Name: string): TArray<string>;
  var
    ArrayValue: TJSONValue;
    ArrayItem: TJSONValue;
    Index: Integer;
  begin
    SetLength(Result, 0);
    ArrayValue := JsonObject.GetValue(Name);
    if ArrayValue is TJSONArray then
    begin
      SetLength(Result, TJSONArray(ArrayValue).Count);
      Index := 0;
      for ArrayItem in TJSONArray(ArrayValue) do
      begin
        Result[Index] := ArrayItem.Value;
        Inc(Index);
      end;
    end;
  end;
begin
  Result := TTemplateResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid template response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FCurrentVersionId := GetStringField('current_version_id');
    Result.FAlias := GetStringField('alias');
    Result.FName := GetStringField('name');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FUpdatedAt := GetStringField('updated_at');
    Result.FStatus := GetStringField('status');
    Result.FPublishedAt := GetStringField('published_at');
    Result.FFrom := GetStringField('from');
    Result.FSubject := GetStringField('subject');
    Result.FHtml := GetStringField('html');
    Result.FText := GetStringField('text');
    Result.FReplyTo := GetStringArrayField('reply_to');
    if Assigned(JsonObject.GetValue('has_unpublished_versions')) then
      Result.FHasUnpublishedVersions :=
        SameText(JsonObject.GetValue('has_unpublished_versions').Value, 'true');

    VariablesValue := JsonObject.GetValue('variables');
    if VariablesValue is TJSONArray then
      for VarItem in TJSONArray(VariablesValue) do
        if VarItem is TJSONObject then
          Result.FVariables.Add(TJSONObject.ParseJSONValue(VarItem.ToJSON) as TJSONObject);
  finally
    JsonValue.Free;
  end;
end;

{ TTemplateDeleteResponse }

class function TTemplateDeleteResponse.CreateFromJson(AJson: string): TTemplateDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TTemplateDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid template delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TTemplateListResponse }

constructor TTemplateListResponse.Create;
begin
  FData := TObjectList<TTemplateResponse>.Create(True);
end;

destructor TTemplateListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TTemplateListResponse.CreateFromJson(AJson: string): TTemplateListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TTemplateListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid template list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TTemplateResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TWebhookMessage }

function TWebhookMessage.ToJson: string;
var
  LJson: TJSONObject;
  LJsonEvents: TJSONArray;
  LEvent: string;
begin
  LJson := TJSONObject.Create;
  try
    if FEndpoint <> '' then
      LJson.AddPair('endpoint', FEndpoint);
    if Length(FEvents) > 0 then
    begin
      LJsonEvents := TJSONArray.Create;
      for LEvent in FEvents do
        LJsonEvents.Add(LEvent);
      LJson.AddPair('events', LJsonEvents);
    end;
    if FStatus <> '' then
      LJson.AddPair('status', FStatus);
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TWebhookResponse }

class function TWebhookResponse.CreateFromJson(AJson: string): TWebhookResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;

  function GetStringArrayField(const Name: string): TArray<string>;
  var
    ArrayValue: TJSONValue;
    ArrayItem: TJSONValue;
    Index: Integer;
  begin
    SetLength(Result, 0);
    ArrayValue := JsonObject.GetValue(Name);
    if ArrayValue is TJSONArray then
    begin
      SetLength(Result, TJSONArray(ArrayValue).Count);
      Index := 0;
      for ArrayItem in TJSONArray(ArrayValue) do
      begin
        Result[Index] := ArrayItem.Value;
        Inc(Index);
      end;
    end;
  end;
begin
  Result := TWebhookResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid webhook response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FStatus := GetStringField('status');
    Result.FEndpoint := GetStringField('endpoint');
    Result.FSigningSecret := GetStringField('signing_secret');
    Result.FEvents := GetStringArrayField('events');
  finally
    JsonValue.Free;
  end;
end;

{ TWebhookIdResponse }

class function TWebhookIdResponse.CreateFromJson(AJson: string): TWebhookIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TWebhookIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid webhook response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TWebhookDeleteResponse }

class function TWebhookDeleteResponse.CreateFromJson(AJson: string): TWebhookDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TWebhookDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid webhook delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TWebhookListResponse }

constructor TWebhookListResponse.Create;
begin
  FData := TObjectList<TWebhookResponse>.Create(True);
end;

destructor TWebhookListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TWebhookListResponse.CreateFromJson(AJson: string): TWebhookListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TWebhookListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid webhook list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TWebhookResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationMessage }

function TAutomationMessage.ToJson: string;
var
  LJson: TJSONObject;
  LSteps: TJSONValue;
  LConnections: TJSONValue;
begin
  LJson := TJSONObject.Create;
  try
    if FName <> '' then
      LJson.AddPair('name', FName);
    if FStatus <> '' then
      LJson.AddPair('status', FStatus);
    if FStepsJson <> '' then
    begin
      LSteps := TJSONObject.ParseJSONValue(FStepsJson);
      if Assigned(LSteps) then
        LJson.AddPair('steps', LSteps);
    end;
    if FConnectionsJson <> '' then
    begin
      LConnections := TJSONObject.ParseJSONValue(FConnectionsJson);
      if Assigned(LConnections) then
        LJson.AddPair('connections', LConnections);
    end;
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TAutomationIdResponse }

class function TAutomationIdResponse.CreateFromJson(AJson: string): TAutomationIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TAutomationIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationResponse }

constructor TAutomationResponse.Create;
begin
  FSteps := TObjectList<TJSONObject>.Create(True);
  FConnections := TObjectList<TJSONObject>.Create(True);
end;

destructor TAutomationResponse.Destroy;
begin
  FreeAndNil(FSteps);
  FreeAndNil(FConnections);
  inherited;
end;

class function TAutomationResponse.CreateFromJson(AJson: string): TAutomationResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  ArrValue: TJSONValue;
  Item: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TAutomationResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FStatus := GetStringField('status');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FUpdatedAt := GetStringField('updated_at');

    ArrValue := JsonObject.GetValue('steps');
    if ArrValue is TJSONArray then
      for Item in TJSONArray(ArrValue) do
        if Item is TJSONObject then
          Result.FSteps.Add(TJSONObject.ParseJSONValue(Item.ToJSON) as TJSONObject);

    ArrValue := JsonObject.GetValue('connections');
    if ArrValue is TJSONArray then
      for Item in TJSONArray(ArrValue) do
        if Item is TJSONObject then
          Result.FConnections.Add(TJSONObject.ParseJSONValue(Item.ToJSON) as TJSONObject);
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationDeleteResponse }

class function TAutomationDeleteResponse.CreateFromJson(AJson: string): TAutomationDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TAutomationDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationListResponse }

constructor TAutomationListResponse.Create;
begin
  FData := TObjectList<TAutomationResponse>.Create(True);
end;

destructor TAutomationListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TAutomationListResponse.CreateFromJson(AJson: string): TAutomationListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TAutomationListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TAutomationResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationRunResponse }

constructor TAutomationRunResponse.Create;
begin
  FSteps := TObjectList<TJSONObject>.Create(True);
end;

destructor TAutomationRunResponse.Destroy;
begin
  FreeAndNil(FSteps);
  inherited;
end;

class function TAutomationRunResponse.CreateFromJson(AJson: string): TAutomationRunResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  ArrValue: TJSONValue;
  Item: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TAutomationRunResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation run response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FStatus := GetStringField('status');
    Result.FStartedAt := GetStringField('started_at');
    Result.FCompletedAt := GetStringField('completed_at');
    Result.FCreatedAt := GetStringField('created_at');

    ArrValue := JsonObject.GetValue('steps');
    if ArrValue is TJSONArray then
      for Item in TJSONArray(ArrValue) do
        if Item is TJSONObject then
          Result.FSteps.Add(TJSONObject.ParseJSONValue(Item.ToJSON) as TJSONObject);
  finally
    JsonValue.Free;
  end;
end;

{ TAutomationRunListResponse }

constructor TAutomationRunListResponse.Create;
begin
  FData := TObjectList<TAutomationRunResponse>.Create(True);
end;

destructor TAutomationRunListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TAutomationRunListResponse.CreateFromJson(AJson: string): TAutomationRunListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TAutomationRunListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid automation run list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TAutomationRunResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TEventMessage }

function TEventMessage.ToJson: string;
var
  LJson: TJSONObject;
  LSchema: TJSONValue;
begin
  LJson := TJSONObject.Create;
  try
    if FName <> '' then
      LJson.AddPair('name', FName);
    if FSchemaJson <> '' then
    begin
      LSchema := TJSONObject.ParseJSONValue(FSchemaJson);
      if Assigned(LSchema) then
        LJson.AddPair('schema', LSchema);
    end;
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TEventSendMessage }

function TEventSendMessage.ToJson: string;
var
  LJson: TJSONObject;
  LPayload: TJSONValue;
begin
  LJson := TJSONObject.Create;
  try
    if FEvent <> '' then
      LJson.AddPair('event', FEvent);
    if FContactId <> '' then
      LJson.AddPair('contact_id', FContactId);
    if FEmail <> '' then
      LJson.AddPair('email', FEmail);
    if FPayloadJson <> '' then
    begin
      LPayload := TJSONObject.ParseJSONValue(FPayloadJson);
      if Assigned(LPayload) then
        LJson.AddPair('payload', LPayload);
    end;
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TEventIdResponse }

class function TEventIdResponse.CreateFromJson(AJson: string): TEventIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TEventIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid event response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TEventResponse }

destructor TEventResponse.Destroy;
begin
  FreeAndNil(FSchema);
  inherited;
end;

class function TEventResponse.CreateFromJson(AJson: string): TEventResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  SchemaValue: TJSONValue;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TEventResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid event response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FCreatedAt := GetStringField('created_at');
    Result.FUpdatedAt := GetStringField('updated_at');

    SchemaValue := JsonObject.GetValue('schema');
    if SchemaValue is TJSONObject then
      Result.FSchema := TJSONObject.ParseJSONValue(SchemaValue.ToJSON) as TJSONObject;
  finally
    JsonValue.Free;
  end;
end;

{ TEventDeleteResponse }

class function TEventDeleteResponse.CreateFromJson(AJson: string): TEventDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TEventDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid event delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TEventSendResponse }

class function TEventSendResponse.CreateFromJson(AJson: string): TEventSendResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TEventSendResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid event send response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('event')) then
      Result.FEvent := JsonObject.GetValue('event').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TEventListResponse }

constructor TEventListResponse.Create;
begin
  FData := TObjectList<TEventResponse>.Create(True);
end;

destructor TEventListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TEventListResponse.CreateFromJson(AJson: string): TEventListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TEventListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid event list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TEventResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

{ TTopicMessage }

function TTopicMessage.ToJson: string;
var
  LJson: TJSONObject;
begin
  LJson := TJSONObject.Create;
  try
    if FName <> '' then
      LJson.AddPair('name', FName);
    if FDescription <> '' then
      LJson.AddPair('description', FDescription);
    if FDefaultSubscription <> '' then
      LJson.AddPair('default_subscription', FDefaultSubscription);
    if FVisibility <> '' then
      LJson.AddPair('visibility', FVisibility);
    Result := LJson.ToJSON;
  finally
    LJson.Free;
  end;
end;

{ TTopicIdResponse }

class function TTopicIdResponse.CreateFromJson(AJson: string): TTopicIdResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TTopicIdResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid topic response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
  finally
    JsonValue.Free;
  end;
end;

{ TTopicResponse }

class function TTopicResponse.CreateFromJson(AJson: string): TTopicResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;

  function GetStringField(const Name: string): string;
  var
    Value: TJSONValue;
  begin
    Result := '';
    Value := JsonObject.GetValue(Name);
    if Assigned(Value) and not (Value is TJSONNull) then
      Result := Value.Value;
  end;
begin
  Result := TTopicResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid topic response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    Result.FObjectType := GetStringField('object');
    Result.FId := GetStringField('id');
    Result.FName := GetStringField('name');
    Result.FDescription := GetStringField('description');
    Result.FDefaultSubscription := GetStringField('default_subscription');
    Result.FVisibility := GetStringField('visibility');
    Result.FCreatedAt := GetStringField('created_at');
  finally
    JsonValue.Free;
  end;
end;

{ TTopicDeleteResponse }

class function TTopicDeleteResponse.CreateFromJson(AJson: string): TTopicDeleteResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
begin
  Result := TTopicDeleteResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid topic delete response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('id')) then
      Result.FId := JsonObject.GetValue('id').Value;
    if Assigned(JsonObject.GetValue('deleted')) then
      Result.FDeleted := SameText(JsonObject.GetValue('deleted').Value, 'true');
  finally
    JsonValue.Free;
  end;
end;

{ TTopicListResponse }

constructor TTopicListResponse.Create;
begin
  FData := TObjectList<TTopicResponse>.Create(True);
end;

destructor TTopicListResponse.Destroy;
begin
  FreeAndNil(FData);
  inherited;
end;

class function TTopicListResponse.CreateFromJson(AJson: string): TTopicListResponse;
var
  JsonValue: TJSONValue;
  JsonObject: TJSONObject;
  DataValue: TJSONValue;
  Item: TJSONValue;
begin
  Result := TTopicListResponse.Create;
  JsonValue := TJSONObject.ParseJSONValue(AJson);
  try
    if not (JsonValue is TJSONObject) then
      raise Exception.CreateFmt('Invalid topic list response: %s', [AJson]);
    JsonObject := TJSONObject(JsonValue);
    if Assigned(JsonObject.GetValue('object')) then
      Result.FObjectType := JsonObject.GetValue('object').Value;
    if Assigned(JsonObject.GetValue('has_more')) then
      Result.FHasMore := SameText(JsonObject.GetValue('has_more').Value, 'true');
    DataValue := JsonObject.GetValue('data');
    if DataValue is TJSONArray then
      for Item in TJSONArray(DataValue) do
        if Item is TJSONObject then
          Result.FData.Add(TTopicResponse.CreateFromJson(Item.ToJSON));
  finally
    JsonValue.Free;
  end;
end;

end.
