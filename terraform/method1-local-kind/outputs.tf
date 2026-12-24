output "created_namespaces" {
  description = "List of Terraform-managed Kubernetes namespaces for cap02-fintech-java-microservices"
  value       = [for ns in kubernetes_namespace.cap02_envs : ns.metadata[0].name]
}
