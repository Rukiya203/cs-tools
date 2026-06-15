import ballerina/http;
# The response if there's an Internal Server Error.
# + body - Error detail body.
public type DashboardInternalServerError record {|
    *http:InternalServerError;
    ErrorDetail body;
|};
# Represents the error message body.
# + message - Human-readable error message.
# + error - Error type string.
public type ErrorDetail record {|
    string message;
    string 'error;
|};
