targetScope = 'subscription'

@description('Resource ID of the Log Analytics Workspace receiving Azure Activity logs.')
param workspaceResourceId string

@description('Name of the subscription diagnostic setting.')
param diagnosticSettingName string = 'send-activity-to-sentinel-lab'

resource subscriptionActivityLogs 'Microsoft.Insights/diagnosticSettings@2021-05-01-preview' = {
  name: diagnosticSettingName
  properties: {
    workspaceId: workspaceResourceId
    logs: [
      {
        category: 'Administrative'
        enabled: true
      }
      {
        category: 'Security'
        enabled: true
      }
      {
        category: 'ServiceHealth'
        enabled: true
      }
      {
        category: 'Alert'
        enabled: true
      }
      {
        category: 'Recommendation'
        enabled: true
      }
      {
        category: 'Policy'
        enabled: true
      }
      {
        category: 'Autoscale'
        enabled: true
      }
      {
        category: 'ResourceHealth'
        enabled: true
      }
    ]
  }
}

output diagnosticSettingId string = subscriptionActivityLogs.id
