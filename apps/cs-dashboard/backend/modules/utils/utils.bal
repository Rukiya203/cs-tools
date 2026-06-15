import ballerina/log;
import cre_dashboard_backend.types;

# Builds a standard 500 response and logs the error.
# + err - Error obtained from the failed operation
# + return - `DashboardInternalServerError` with a standard body
public isolated function getHTTPInternalServerErrorResponse(error err) returns types:DashboardInternalServerError {
    log:printError(err.message(), 'error = error(err.toString()));
    return {
        body: {
            message: "Internal Server Error",
            'error: "internal server error"
        }
    };
}
