
type NotificationRequest record {|
    string templateId;
    string recipientEmail;
    string recipientName;
    string subject?;
    map<string> variables;
|};

type NotificationResponse record {|
    string notificationId;
    # "sent", "failed", "queued"
    string status;
    string recipientEmail;
    string timestamp;
|};

type EmailTemplate record {|
    string id;
    string subject;
    string htmlBody;
    string plainTextBody;
|};
