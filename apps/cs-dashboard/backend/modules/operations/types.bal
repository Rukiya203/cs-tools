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

    // ---Security Report Metrics ---
    # Open security report cases
    int securityOpenCount = 0;
    # Security cases in progress of analysis
    int securityInProgressAnalysisCount = 0;
    # Security cases in progress of being fixed
    int securityInProgressFixedCount = 0;
    # Security SLA violations count
    int securitySlaViolationCount = 0;

    // ---Missing SRE Metrics ---
    # SRE open incidents count
    int sreOpenIncidentsCount = 0;
    # SRE open change requests count
    int sreOpenCrCount = 0;
    # SRE open problems count
    int sreOpenProblemsCount = 0;
    # SRE SLA violations count
    int sreSlaViolationsCount = 0;
    # SRE in progress incidents count
    int sreInProgressIncidentsCount = 0;
    # SRE in progress change requests count
    int sreInProgressCrCount = 0;
    # SRE awaiting information change requests count
    int sreAwaitingInfoCrCount = 0;
    # SRE in progress problems count
    int sreInProgressProblemsCount = 0;
    # SRE open service requests count
    int sreOpenSrCount = 0;
    # SRE in progress service requests count
    int sreInProgressSrCount = 0;

    // --- FDE Metrics ---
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