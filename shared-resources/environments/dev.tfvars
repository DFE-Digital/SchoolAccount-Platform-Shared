location = "uksouth"

resource_group_name = "s268d01rg-uks-sa-shared"

log_analytics_workspace_name = "s268d01log-sa-shared"

application_insights_name = "s268d01appi-sa-shared"

shared_browser_application_insights_name = "s268d01appi-sa-shared-browser"

storage_account_name = "s268d01stsashared"

# azure-webjobs-hosts and azure-webjobs-secrets are left out: the Functions host creates and owns them.
storage_containers = [
  "databasearchivedfeconnectclosure",
  "s268d01app-sa-connect-weblogs",
  "s268d01app-sa-dashboard-weblogs",
  "s268d01app-sa-frontend-weblogs",
  "s268d01app-sa-reportingds-weblogs",
  "schoolaccount-guidance-content",
  "schoolaccount-web-data-protection",
  "temp-file-uploads",
]

tags = {
  "Environment"      = "Dev"
  "Parent Business"  = "Funding and Allocations"
  "Portfolio"        = "Education and Skills Funding Agency"
  "Product"          = "School Account"
  "Service"          = "Funding and Allocations"
  "Service Line"     = "Funding"
  "Service Offering" = "School Account"
}
