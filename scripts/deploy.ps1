param(
    [string]$ResourceGroupName = "rg-azure-security-monitoring-lab",
    [string]$Location = "canadacentral",
    [string]$WorkspaceName = "law-sentinel-lab",
    [int]$RetentionDays = 30,
    [int]$DailyQuotaGb = 1
)

$ErrorActionPreference = "Stop"

Write-Host "== Azure Security Monitoring Lab deployment =="
Write-Host "Resource group : $ResourceGroupName"
Write-Host "Location       : $Location"
Write-Host "Workspace      : $WorkspaceName"
Write-Host "Retention days : $RetentionDays"
Write-Host "Daily quota GB : $DailyQuotaGb"

Write-Host "`nChecking Azure account..."
az account show --output table

Write-Host "`nCreating resource group if needed..."
az group create `
  --name $ResourceGroupName `
  --location $Location `
  --output table

Write-Host "`nDeploying Bicep template..."
az deployment group create `
  --resource-group $ResourceGroupName `
  --template-file "infra/main.bicep" `
  --parameters workspaceName=$WorkspaceName retentionInDays=$RetentionDays dailyQuotaGb=$DailyQuotaGb `
  --output table

Write-Host "`nDeployment complete. Open Microsoft Sentinel and select workspace: $WorkspaceName"
Write-Host "Next: follow docs/02-enable-data-sources.md"
