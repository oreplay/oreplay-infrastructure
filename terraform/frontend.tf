# Staging for the frontend, deployed from the dev branch of oreplay-frontend. It runs on the Free plan
# without the Front Door add-on, so production can be moved to that setup once staging proves it.
resource "azurerm_static_web_app" "frontend_staging" {
    name                = "${var.name_prefix}-frontend-staging"
    resource_group_name = azurerm_resource_group.rg.name
    # Static Web Apps are not offered in spaincentral; production also lives in westeurope.
    location            = "westeurope"
    sku_tier            = "Free"
    sku_size            = "Free"
}

output "frontend_staging_host" {
    value = azurerm_static_web_app.frontend_staging.default_host_name
}

# The GitHub Action deploys with this token; it grants nothing beyond deploying to staging.
output "frontend_staging_deploy_token" {
    value     = azurerm_static_web_app.frontend_staging.api_key
    sensitive = true
}
