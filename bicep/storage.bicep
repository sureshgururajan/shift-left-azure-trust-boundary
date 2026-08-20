// Azure Storage Account targeting Approved Vendor Analytics Exception (EXC-AZURE-2026-01)
param location string = resourceGroup().location
param storageAccountName string = 'stvendoranalytics01'

// VENDOR EXPORT SCENARIO:
// Targets approved vendor storage account stvendoranalytics01 (Matches Exception ID EXC-AZURE-2026-01)
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    publicNetworkAccess: 'Enabled'
    networkAcls: {
      bypass: 'AzureServices'
      defaultAction: 'Allow'
    }
  }
}
