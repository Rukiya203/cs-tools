import cre_dashboard_backend.operations;
import cre_dashboard_backend.types;
import cre_dashboard_backend.utils;

import ballerina/http;

@http:ServiceConfig {
    cors: {
        allowOrigins: ["http://localhost:5173"],
        allowMethods: ["GET"],
        allowHeaders: ["Content-Type"]
    }
}
service /api/v1 on new http:Listener(8080) {

    resource function get cre/metrics() returns operations:CreDashboardDetails|types:DashboardInternalServerError {
        do {
            return check operations:getDashboardSummary();
        } on fail error err {
            return utils:getHTTPInternalServerErrorResponse(err);
        }
    }
}
