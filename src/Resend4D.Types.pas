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

end.
