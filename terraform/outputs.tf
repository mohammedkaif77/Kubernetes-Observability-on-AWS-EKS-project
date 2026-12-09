output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "eks_cluster_name" {
  description = "EKS Cluster Name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS API Endpoint"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_version" {
  description = "Kubernetes Version"
  value       = module.eks.cluster_version
}

output "node_group_info" {
  description = "EKS Managed Node Groups"
  value       = module.eks.eks_managed_node_groups
  sensitive   = true
}