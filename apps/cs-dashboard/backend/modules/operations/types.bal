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
    # Cases marked as escalations
    int escalationCount;
    # Cases awaiting information from the customer
    int awaitingInfoCount;
    # Cases waiting on WSO2
    int waitingOnWso2Count;
    # Cases waiting on the product team
    int waitingOnProductCount;
    # Cases currently being fixed
    int beingFixedCount;
    # Migration-related cases
    int migrationCount;
    # Cases open for more than thirty days
    int thirtyPlusDaysCount;
    # Cases created today
    int createdTodayCount;
    # Cases resolved today
    int resolvedTodayCount;
    # FDE onboarding cases that are open
    int fdeOpenOnboardingCount;
    # FDE onboarding cases that are in progress
    int fdeInProgressOnboardingCount;
    # FDE onboarding cases that are active
    int fdeActiveOnboardingCount;
    # FDE engagement cases that are open
    int fdeOpenEngagementsCount;
    # FDE engagement cases that are in progress
    int fdeInProgressEngagementsCount;
    # FDE engagement cases that are active
    int fdeActiveEngagementsCount;
|};

# Wrapper for the ServiceNow CRE data API's {"result": ...} structure.
public type ServiceNowDashboardResponse record {|
    # The nested CRE dashboard metrics object
    CreDashboardDetails result;
|};
