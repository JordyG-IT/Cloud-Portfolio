#SQL Server and Db


resource "azurerm_mssql_server" "sql_webapp" {
  # checkov:skip=CKV2_AZURE_2:Vulnerability Assessment not needed for lab workloads.
  # checkov:skip=CKV_AZURE_23: Auditing not required for lab workload.
  # checkov:skip=CKV_AZURE_24: Auditing retention for 90 days not required for lab workload.
  # checkov:skip=CKV2_AZURE_45:Sql is connected via private endpoint, checkov not catching it.
  name                          = var.sql_server_name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = "12.0"
  administrator_login           = var.sql_admin_login
  administrator_login_password  = var.sql_admin_pass
  public_network_access_enabled = false
  tags                          = var.tags
  minimum_tls_version           = "1.2"
}