data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "private_endpoint" {
  source   = "Azure/avm-res-network-privateendpoint/azurerm"
  version  = "0.2.0"
  for_each = var.private_endpoints

  name                                       = local.private_endpoints_names[each.key]
  location                                   = var.location
  resource_group_name                        = var.resource_group_name
  tags                                       = local.private_endpoints_tags[each.key]
  enable_telemetry                           = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  network_interface_name                     = each.value.network_interface_name != null ? each.value.network_interface_name : "${local.private_endpoints_names[each.key]}-nic"
  subnet_resource_id                         = each.value.subnet_resource_id
  application_security_group_association_ids = each.value.application_security_group_association_ids
  lock                                       = each.value.lock
  role_assignments                           = each.value.role_assignments
  subresource_names                          = each.value.subresource_names
  private_connection_resource_id             = each.value.private_connection_resource_id
  ip_configurations                          = each.value.ip_configurations
  private_dns_zone_group_name                = each.value.private_dns_zone_group_name
  private_dns_zone_resource_ids              = each.value.private_dns_zone_resource_ids
  private_service_connection_name            = each.value.private_service_connection_name
}
