import ballerina/http;

final http:Client userClient = check new (string `${userServiceUrl}`, timeout = backendTimeoutSeconds);
final http:Client orderClient = check new (string `${orderServiceUrl}`, timeout = backendTimeoutSeconds);
final http:Client recommendationClient = check new (recommendationServiceUrl, timeout = backendTimeoutSeconds);
