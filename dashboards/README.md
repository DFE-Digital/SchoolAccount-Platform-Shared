# Dashboards

Grafana dashboards for Azure Monitor dashboards with Grafana. These aren't deployed by Terraform,
they're imported by hand in the Azure portal.

## SchoolAccount deployments

`schoolaccount-deployments.json` shows the version each container app is running in dev, preprod
and prod, as a component by environment grid. It reads the image tag from Azure Resource Graph, so
a new container app shows up as a new row without any change to the dashboard.

Clicking a version opens the deploy runs for it on GitHub. In preprod and prod there's also a link
to compare it with the previous environment, which shows what's waiting to be promoted.

To see any data you need Reader on all three subscriptions, otherwise the columns for the ones
you can't read stay empty.

### Importing it

1. In the Azure portal, open **Monitor** and then **Dashboards with Grafana**.
2. Choose **New** then **Import**, and upload the JSON file.
3. Save it in the development subscription. The `Microsoft.Dashboard` resource provider isn't
   registered in production, so saving there fails.
4. Pick the Azure Monitor data source when asked.

### Updating it

Open the dashboard, go to **Settings** then **JSON Model**, and paste the new JSON over the old,
keeping the existing `uid`, `id` and `version` values. Importing it again works too, but creates a
second dashboard, so delete the old one afterwards.
