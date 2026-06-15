# CRE dashboard metrics returned to the frontend.
public type CreDashboardDetails record {|
    # Total open cases
    int totalCount;
    # Incidents at WSO2
    int atWso2IncidentsCount;
    # Cases with SLA violations
    int slaViolationsCount;
    # Cases in progress
    int inProgressCount;
|};

# Wrapper for the ServiceNow CRE data API's {"result": ...} structure.
public type ServiceNowDashboardResponse record {|
    # The nested CRE dashboard metrics object
    CreDashboardDetails result;
|};
