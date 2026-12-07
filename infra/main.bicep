// Azure Static Web App that hosts the portfolio.
// Deployed by .github/workflows/azure-static-web-apps.yml; the site files are
// uploaded separately with the app's deployment token.

@description('Name of the Static Web App.')
param name string = 'swa-portfolio'

@description('Region for the resource. Static files are served from the global edge regardless; eastus2 is the closest allowed region to the US and Latin America.')
@allowed([
  'westus2'
  'centralus'
  'eastus2'
  'westeurope'
  'eastasia'
])
param location string = 'eastus2'

@description('Pricing tier. Keep Free to stay at no cost.')
@allowed([
  'Free'
  'Standard'
])
param sku string = 'Free'

resource staticSite 'Microsoft.Web/staticSites@2023-12-01' = {
  name: name
  location: location
  sku: {
    name: sku
    tier: sku
  }
  // No repositoryUrl/branch: the GitHub Action deploys with a token, so Azure
  // must not create its own workflow in the repository.
  properties: {}
}

output name string = staticSite.name
output defaultHostname string = staticSite.properties.defaultHostname
