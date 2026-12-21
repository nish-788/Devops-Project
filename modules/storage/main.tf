# Storage Account for static assets.
# Storage account names must be 3-24 chars, lowercase letters and numbers only,
# so we strip dashes from the prefix and add a short suffix.
resource "azurerm_storage_account" "this" {
  name                     = "${replace(lower(var.prefix), "-", "")}assets"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Keep the default public access off; blobs are private unless you open them.
  allow_nested_items_to_be_public = false

  tags = {
    project = var.prefix
    purpose = "static-assets"
  }
}
