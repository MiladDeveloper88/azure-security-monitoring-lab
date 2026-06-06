@description('Existing Log Analytics Workspace name that has Microsoft Sentinel enabled.')
param workspaceName string

@description('Display name for the Microsoft Sentinel scheduled analytics rule.')
param ruleDisplayName string

@description('Rule description.')
param description string = 'Portfolio lab detection rule deployed from Bicep.'

@description('KQL query for the rule.')
param query string

@allowed([
  'Informational'
  'Low'
  'Medium'
  'High'
])
param severity string = 'Medium'

@description('How often the query runs, ISO 8601 duration.')
param queryFrequency string = 'PT1H'

@description('Lookback window for the query, ISO 8601 duration.')
param queryPeriod string = 'PT1H'

@description('MITRE ATT&CK tactics.')
param tactics array = []

@description('MITRE ATT&CK techniques.')
param techniques array = []

resource workspace 'Microsoft.OperationalInsights/workspaces@2022-10-01' existing = {
  name: workspaceName
}

resource alertRule 'Microsoft.SecurityInsights/alertRules@2023-02-01-preview' = {
  scope: workspace
  name: guid(workspace.id, ruleDisplayName)
  kind: 'Scheduled'
  properties: {
    displayName: ruleDisplayName
    description: description
    enabled: true
    severity: severity
    query: query
    queryFrequency: queryFrequency
    queryPeriod: queryPeriod
    triggerOperator: 'GreaterThan'
    triggerThreshold: 0
    suppressionDuration: 'PT5H'
    suppressionEnabled: false
    tactics: tactics
    techniques: techniques
    incidentConfiguration: {
      createIncident: true
      groupingConfiguration: {
        enabled: true
        reopenClosedIncident: false
        lookbackDuration: 'PT5H'
        matchingMethod: 'AllEntities'
      }
    }
    eventGroupingSettings: {
      aggregationKind: 'SingleAlert'
    }
  }
}

output ruleId string = alertRule.id
output ruleName string = alertRule.name
