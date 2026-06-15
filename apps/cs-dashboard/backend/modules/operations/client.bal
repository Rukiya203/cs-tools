import ballerina/http;

configurable string username = ?;
configurable string password = ?;
configurable string snHost = ?;

final http:Client snClient = check new (snHost,
    auth = {
        username: username,
        password: password
    },
    poolConfig = {
        minEvictableIdleTime: 120
    },
    httpVersion = http:HTTP_1_1,
    http1Settings = {
        keepAlive: http:KEEPALIVE_NEVER
    },
    retryConfig = {
        count: 2,
        statusCodes: [
            http:STATUS_INTERNAL_SERVER_ERROR,
            http:STATUS_REQUEST_TIMEOUT,
            http:STATUS_BAD_GATEWAY,
            http:STATUS_SERVICE_UNAVAILABLE,
            http:STATUS_GATEWAY_TIMEOUT
        ]
    }
);
