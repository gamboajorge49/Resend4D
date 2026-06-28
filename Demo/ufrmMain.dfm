object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Resend4D Demo'
  ClientHeight = 657
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  DesignSize = (
    900
    657)
  TextHeight = 15
  object lblApiKey: TLabel
    Left = 16
    Top = 12
    Width = 40
    Height = 15
    Caption = 'API Key'
  end
  object lblFrom: TLabel
    Left = 16
    Top = 64
    Width = 28
    Height = 15
    Caption = 'From'
  end
  object lblSubject: TLabel
    Left = 456
    Top = 64
    Width = 39
    Height = 15
    Caption = 'Subject'
  end
  object lblHtmlBody: TLabel
    Left = 16
    Top = 116
    Width = 63
    Height = 15
    Caption = 'HTML Body'
  end
  object lblTo: TLabel
    Left = 16
    Top = 168
    Width = 13
    Height = 15
    Caption = 'To'
  end
  object lblBatchTo1: TLabel
    Left = 16
    Top = 224
    Width = 55
    Height = 15
    Caption = 'Batch To 1'
  end
  object lblBatchTo2: TLabel
    Left = 456
    Top = 224
    Width = 55
    Height = 15
    Caption = 'Batch To 2'
  end
  object lblEmailId: TLabel
    Left = 16
    Top = 284
    Width = 43
    Height = 15
    Caption = 'Email ID'
  end
  object lblScheduledAt: TLabel
    Left = 16
    Top = 336
    Width = 126
    Height = 15
    Caption = 'Scheduled At (ISO 8601)'
  end
  object lblAttachmentId: TLabel
    Left = 16
    Top = 388
    Width = 77
    Height = 15
    Caption = 'Attachment ID'
  end
  object lblLog: TLabel
    Left = 16
    Top = 444
    Width = 20
    Height = 15
    Caption = 'Log'
  end
  object edtApiKey: TEdit
    Left = 16
    Top = 30
    Width = 868
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 0
  end
  object edtFrom: TEdit
    Left = 16
    Top = 82
    Width = 424
    Height = 23
    TabOrder = 1
  end
  object edtSubject: TEdit
    Left = 456
    Top = 82
    Width = 428
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 2
  end
  object edtHtmlBody: TEdit
    Left = 16
    Top = 134
    Width = 868
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 3
  end
  object edtTo: TEdit
    Left = 16
    Top = 186
    Width = 716
    Height = 23
    TabOrder = 4
  end
  object Button1: TButton
    Left = 748
    Top = 183
    Width = 136
    Height = 30
    Caption = 'Send mail'
    TabOrder = 5
    OnClick = Button1Click
  end
  object edtBatchTo1: TEdit
    Left = 16
    Top = 242
    Width = 424
    Height = 23
    TabOrder = 6
  end
  object edtBatchTo2: TEdit
    Left = 456
    Top = 242
    Width = 276
    Height = 23
    TabOrder = 7
  end
  object Button2: TButton
    Left = 748
    Top = 239
    Width = 136
    Height = 30
    Caption = 'Send batch'
    TabOrder = 8
    OnClick = Button2Click
  end
  object edtEmailId: TEdit
    Left = 16
    Top = 302
    Width = 588
    Height = 23
    TabOrder = 9
  end
  object btnRetrieve: TButton
    Left = 612
    Top = 299
    Width = 128
    Height = 30
    Caption = 'Retrieve Email'
    TabOrder = 10
    OnClick = btnRetrieveClick
  end
  object btnCancelEmail: TButton
    Left = 748
    Top = 299
    Width = 136
    Height = 30
    Caption = 'Cancel Email'
    TabOrder = 11
    OnClick = btnCancelEmailClick
  end
  object edtScheduledAt: TEdit
    Left = 16
    Top = 354
    Width = 716
    Height = 23
    TabOrder = 12
  end
  object btnUpdateEmail: TButton
    Left = 748
    Top = 351
    Width = 136
    Height = 30
    Caption = 'Update Email'
    TabOrder = 13
    OnClick = btnUpdateEmailClick
  end
  object edtAttachmentId: TEdit
    Left = 16
    Top = 406
    Width = 588
    Height = 23
    TabOrder = 14
  end
  object btnListAttachments: TButton
    Left = 612
    Top = 403
    Width = 128
    Height = 30
    Caption = 'List Attachments'
    TabOrder = 15
    OnClick = btnListAttachmentsClick
  end
  object btnGetAttachment: TButton
    Left = 748
    Top = 403
    Width = 136
    Height = 30
    Caption = 'Get Attachment'
    TabOrder = 17
    OnClick = btnGetAttachmentClick
  end
  object MemoLog: TMemo
    Left = 16
    Top = 462
    Width = 868
    Height = 179
    Anchors = [akLeft, akTop, akRight, akBottom]
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 16
    ExplicitHeight = 342
  end
end
