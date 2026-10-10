output "private_endpoints" {
  description = "Map (same keys as var.private_endpoints) of every output from each private endpoints created -- see upstream module docs for the full shape."
  value       = module.private_endpoint
}
