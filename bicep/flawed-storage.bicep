// Flawed Azure Storage Account lacking Network Boundary Controls
param location string = resourceGroup().location
param storageAccountName string = 'stprodworkloaddata'

// FLAWED PR SCENARIO:
// publicNetworkAccess: 'Enabled' and defaultAction: 'Allow' permits external exfiltration
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-01-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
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

// Managed Identity for Data Processing Workload
resource userAssignedIdentity 'Microsoft.ManagedIdentity/userAssignedIdentities@2023-01-31' = {
  name: 'id-dataprocessor'
  location: location
}

// Storage Blob Container
resource blobContainer 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-01-01' = {
  name: '${storageAccountName}/default/prod-workload-data'
}
