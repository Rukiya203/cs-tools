import ballerina/http;
import ballerina/log;

# Fetch the CRE dashboard summary from the ServiceNow scripted REST API.
# + return - CRE dashboard details or an error
public isolated function getDashboardSummary() returns CreDashboardDetails|error {
    http:Response response = check snClient->/api/wso2/cre_data/get_cre_data;

    if response.statusCode != 200 {
        log:printError(string `ServiceNow API failed with status: ${response.statusCode}`);
        return error(string `ServiceNow API failed with status: ${response.statusCode}`);
    }

    json payload = check response.getJsonPayload();
    ServiceNowDashboardResponse snResponseWrapper = check payload.cloneWithType(ServiceNowDashboardResponse);

    return snResponseWrapper.result;
}
