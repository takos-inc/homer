output "launch_url" {
  description = "Canonical HTTPS address assigned by the Edge Worker Resource."
  value       = edge_worker.worker.url
}

output "app_url" {
  description = "Canonical application origin without trailing slash."
  value       = trimsuffix(edge_worker.worker.url, "/")
}

output "worker_name" {
  description = "Edge Worker Resource name."
  value       = edge_worker.worker.name
}

output "edge_resource_ids" {
  description = "Host-assigned Edge 2.0.0 Resource UIDs created for this Homer installation."
  value = {
    worker = edge_worker.worker.id
  }
}
