location = "uksouth"

resource_group_name = "s268t05rg-uks-sa-shared"

log_analytics_workspace_name = "s268t05log-sa-shared"

application_insights_name = "s268t05appi-sa-shared"

shared_browser_application_insights_name = "s268t05appi-sa-shared-browser"

storage_account_name = "s268t05stsashared"

# Left out: azure-webjobs-hosts and azure-webjobs-secrets, which the Functions host creates and owns, and
# schoolaccount-guidance-content and schoolaccount-web-data-protection, which SchoolAccount-Web-Infra manages.
storage_containers = [
  "databasearchivedfeconnectclosure",
  "s268t05app-sa-connect-weblogs",
  "s268t05app-sa-dashboard-weblogs",
  "s268t05app-sa-frontend-weblogs",
  "s268t05app-sa-reportingds-weblogs",
]

tags = {
  "Environment"      = "Test"
  "Parent Business"  = "Funding and Allocations"
  "Portfolio"        = "Education and Skills Funding Agency"
  "Product"          = "School Account"
  "Service"          = "Funding and Allocations"
  "Service Line"     = "Funding"
  "Service Offering" = "School Account"
}
