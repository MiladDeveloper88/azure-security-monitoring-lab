@description('Azure region for the monitoring lab resources.')
param location string = resourceGroup().location

@description('Name of the Log Analytics Workspace.')
param workspaceName string = 'law-sentinel-lab-${uniqueString(resourceGroup().id)}'

@description('Log retention in days. Keep this low for a personal lab.')
@minValue(30)
@maxValue(730)
param retentionInDays int = 30

@description('Daily ingestion cap in GB. Use a small value for cost control.')
@minValue(1)
@maxValue(10)
param dailyQuotaGb int = 1

@description('Tags applied to all resources.')
param tags object = {
  project: 'azure-security-monitoring-lab'
  owner: 'portfolio'
  environment: 'lab'
}

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: workspaceName
  location: location
  tags: tags
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: retentionInDays
    features: {
      enableLogAccessUsingOnlyResourcePermissions: true
    }
    workspaceCapping: {
      dailyQuotaGb: dailyQuotaGb
    }
    publicNetworkAccessForIngestion: 'Enabled'
    publicNetworkAccessForQuery: 'Enabled'
  }
}

// Microsoft Sentinel onboarding state for the workspace.
// After deployment, open Microsoft Sentinel in the Azure portal and verify the workspace is enabled.
resource sentinelOnboarding 'Microsoft.SecurityInsights/onboardingStates@2023-02-01-preview' = {
  scope: logAnalytics
  name: 'default'
  properties: {}
}

output workspaceName string = logAnalytics.name
output workspaceResourceId string = logAnalytics.id
output customerId string = logAnalytics.properties.customerId
output sentinelOnboardingName string = sentinelOnboarding.name
