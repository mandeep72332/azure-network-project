$resourceGroup = "network-rg"
$location = "canadaeast"

Write-Host "Creating resource group..."
az group create --name $resourceGroup --location $location

Write-Host "Deploying Bicep template..."
az deployment group create `
  --resource-group $resourceGroup `
  --template-file main.bicep `
  --parameters @parameters.json

Write-Host "Deployment complete!"