# Portfolio

A single-page portfolio built with plain HTML and CSS — no build step, no dependencies.

**Live site:**

- English: https://jolly-moss-04c1e4b0f.5.azurestaticapps.net/en/index.html
- Spanish: https://jolly-moss-04c1e4b0f.5.azurestaticapps.net/es/index.html

## Languages and URLs

| URL | Page |
| --- | --- |
| `/en/` | English version (`en/index.html`) |
| `/es/` | Spanish version (`es/index.html`) |
| `/` | Redirects to `/es/` for Spanish browsers, otherwise `/en/` |

Both pages share `style.css` and `theme.js`. When you change content, update **both** `en/index.html` and `es/index.html`.

## Edit the content

- Projects — each project is an `<article class="card">`; copy one to add another
- The résumé is not published. The hero "Request my résumé" / "Solicitar mi CV" button opens an email to you with the subject already filled in, so you decide who gets the PDF

Colors are CSS variables at the top of `style.css` (dark theme first, then `[data-theme="light"]`).

## Preview locally

Open `index.html` (or `en/index.html` / `es/index.html`) directly in a browser, or serve the folder:

```sh
python -m http.server 8000
# then visit http://localhost:8000/en/ or http://localhost:8000/es/
```

## Deployment (Azure Static Web Apps)

The site is hosted on **Azure Static Web Apps, Free tier**. The workflow `.github/workflows/azure-static-web-apps.yml`:

- on every push to `main`, deploys the infrastructure in `infra/main.bicep` and uploads the site;
- on pull requests, shows a Bicep `what-if` and publishes a preview environment (URL posted as a PR comment), removed when the PR is closed.

Only the site files (`index.html`, `en/`, `es/`, `style.css`, `theme.js`, `staticwebapp.config.json`) are published.

### One-time setup

With the [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli), after `az login`.

**Windows PowerShell:**

```powershell
cd $env:TEMP
$SUBSCRIPTION_ID = az account show --query id -o tsv
$TENANT_ID = az account show --query tenantId -o tsv
az group create -n rg-portfolio -l eastus2

$APP_ID = az ad app create --display-name gh-portfolio-deploy --query appId -o tsv
az ad sp create --id $APP_ID
az role assignment create --assignee $APP_ID --role Contributor --scope "/subscriptions/$SUBSCRIPTION_ID/resourceGroups/rg-portfolio"

# PowerShell 5.1 mangles inline JSON passed to az, so write it to files first.
'{"name":"main","issuer":"https://token.actions.githubusercontent.com","subject":"repo:MisterSnake@36684081/portfolio@1487297275:ref:refs/heads/main","audiences":["api://AzureADTokenExchange"]}' | Set-Content -Encoding ascii fc-main.json
'{"name":"pull-request","issuer":"https://token.actions.githubusercontent.com","subject":"repo:MisterSnake@36684081/portfolio@1487297275:pull_request","audiences":["api://AzureADTokenExchange"]}' | Set-Content -Encoding ascii fc-pr.json
az ad app federated-credential create --id $APP_ID --parameters fc-main.json
az ad app federated-credential create --id $APP_ID --parameters fc-pr.json
Remove-Item fc-main.json, fc-pr.json

"AZURE_CLIENT_ID=$APP_ID"
"AZURE_TENANT_ID=$TENANT_ID"
"AZURE_SUBSCRIPTION_ID=$SUBSCRIPTION_ID"
```

**Bash (Linux/macOS/Git Bash):**

```sh
SUBSCRIPTION_ID=$(az account show --query id -o tsv)
az group create -n rg-portfolio -l eastus2

APP_ID=$(az ad app create --display-name gh-portfolio-deploy --query appId -o tsv)
az ad sp create --id $APP_ID
az role assignment create --assignee $APP_ID --role Contributor   --scope /subscriptions/$SUBSCRIPTION_ID/resourceGroups/rg-portfolio

az ad app federated-credential create --id $APP_ID --parameters '{"name":"main","issuer":"https://token.actions.githubusercontent.com","subject":"repo:MisterSnake@36684081/portfolio@1487297275:ref:refs/heads/main","audiences":["api://AzureADTokenExchange"]}'
az ad app federated-credential create --id $APP_ID --parameters '{"name":"pull-request","issuer":"https://token.actions.githubusercontent.com","subject":"repo:MisterSnake@36684081/portfolio@1487297275:pull_request","audiences":["api://AzureADTokenExchange"]}'

echo "AZURE_CLIENT_ID=$APP_ID"
echo "AZURE_TENANT_ID=$(az account show --query tenantId -o tsv)"
echo "AZURE_SUBSCRIPTION_ID=$SUBSCRIPTION_ID"
```

Add the three printed values as repository secrets in GitHub (**Settings → Secrets and variables → Actions**). The Contributor role is limited to the `rg-portfolio` resource group.

The first deployment must run from `main` (push, or **Actions → Azure Static Web Apps → Run workflow**), because it creates the Static Web App. PR previews work after that. The site URL (`https://<name>.azurestaticapps.net`) is printed in the "Deploy infrastructure" step as `defaultHostname`.
