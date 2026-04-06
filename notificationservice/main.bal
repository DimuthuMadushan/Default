import ballerina/http;
import ballerina/log;
import ballerina/time;
import ballerina/uuid;

listener http:Listener httpListener = new (8090);

service /notifications on httpListener {
    resource function post send(@http:Payload NotificationRequest request) returns NotificationResponse|error|http:BadRequest {
        do {
            map<EmailTemplate> templates = {
                "order-confirmation": {
                    id: "order-confirmation",
                    subject: "Order Confirmed - {{orderId}}",
                    htmlBody: string `
                        <html>
                        <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
                        <h2 style="color: #2c3e50;">Order Confirmation</h2>
                        <p>Hi {{customerName}},</p>
                        <p>Your order <strong>{{orderId}}</strong> has been confirmed.</p>
                        <table style="width: 100%; border-collapse: collapse;">
                        <tr style="background-color: #f8f9fa;">
                        <td style="padding: 8px; border: 1px solid #dee2e6;">Order Total</td>
                        <td style="padding: 8px; border: 1px solid #dee2e6;">{{orderTotal}}</td>
                        </tr>
                        <tr>
                        <td style="padding: 8px; border: 1px solid #dee2e6;">Estimated Delivery</td>
                        <td style="padding: 8px; border: 1px solid #dee2e6;">{{deliveryDate}}</td>
                        </tr>
                        </table>
                        <p>Thank you for your order!</p>
                        </body>
                        </html>`,
                    plainTextBody: "Hi {{customerName}}, Your order {{orderId}} has been confirmed. Total: {{orderTotal}}. Delivery: {{deliveryDate}}."
                },
                "password-reset": {
                    id: "password-reset",
                    subject: "Password Reset Request",
                    htmlBody: string `
                        <html>
                        <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
                        <h2 style="color: #2c3e50;">Password Reset</h2>
                        <p>Hi {{userName}},</p>
                        <p>Click the link below to reset your password. This link expires in {{expiryMinutes}} minutes.</p>
                        <a href="{{resetLink}}" style="background-color: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px;">Reset Password</a>
                        <p style="color: #7f8c8d; font-size: 12px;">If you did not request this, please ignore this email.</p>
                        </body>
                        </html>`,
                    plainTextBody: "Hi {{userName}}, Reset your password here: {{resetLink}}. Expires in {{expiryMinutes}} minutes."
                },
                "system-alert": {
                    id: "system-alert",
                    subject: "[{{severity}}] System Alert - {{serviceName}}",
                    htmlBody: string `
                        <html>
                        <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
                        <h2 style="color: #e74c3c;">System Alert</h2>
                        <p><strong>Service:</strong> {{serviceName}}</p>
                        <p><strong>Severity:</strong> {{severity}}</p>
                        <p><strong>Message:</strong> {{alertMessage}}</p>
                        <p><strong>Time:</strong> {{timestamp}}</p>
                        </body>
                        </html>`,
                    plainTextBody: "Alert [{{severity}}] {{serviceName}}: {{alertMessage}} at {{timestamp}}"
                }
            };
            string notificationId = uuid:createType1AsString();
            time:Utc now = time:utcNow();
            string timestamp = time:utcToString(now);
            EmailTemplate? baseTemplate = templates[request.templateId];
            if baseTemplate is () {
                return <http:BadRequest>{
                    body: {message: string `Unknown template: ${request.templateId}`}
                };
            }
            EmailTemplate rendered = renderTemplate(baseTemplate, request.variables);

            string status = "failed";
            int attempts = 0;
            int maxAttempts = 3;
            while attempts < maxAttempts {
                attempts = attempts + 1;
                error? sendResult = sendEmail(request.recipientEmail, request.recipientName, rendered);
                if sendResult is () {
                    status = "sent";
                    log:printInfo("Email sent successfully", stackTrace = [], template = request.templateId, recipient = request.recipientEmail, notificationID = notificationId, attempt = attempts);
                    break;
                } else {
                    log:printWarn("Email send attempt failed", notificationId = notificationId, attempt = attempts, 'error = sendResult);
                }
            }
            return {
                    notificationId: notificationId,
                    status: status,
                    recipientEmail: request.recipientEmail,
                    timestamp: timestamp
                };

        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}
