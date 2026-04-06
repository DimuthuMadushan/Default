import ballerina/lang.regexp;

function renderTemplate(EmailTemplate template, map<string> variables) returns EmailTemplate {
    string subject = template.subject;
    string htmlBody = template.htmlBody;
    string plainTextBody = template.plainTextBody;
    foreach [string, string] [key, value] in variables.entries() {
        string:RegExp pattern = re `\{\{ + ${key} + \}\}`;
        subject = regexp:replaceAll(pattern, subject, value);
        htmlBody = regexp:replaceAll(pattern, htmlBody, value);
        plainTextBody = regexp:replaceAll(pattern, plainTextBody, value);

    }
    return {
        id: template.id,
        subject: subject,
        htmlBody: htmlBody,
        plainTextBody: plainTextBody
    };
}

function sendEmail(string toAddress, string toName, EmailTemplate template) returns error? {
    check emailSmtpclient->sendMessage({
        to: toAddress,
        subject: template.subject,
        body: template.htmlBody,
        contentType: "text/html"
    });
}
