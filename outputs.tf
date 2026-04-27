output "cluster_name" {
  description = "The name of the EKS cluster"
  value       = aws_eks_cluster.cluster.name
}

output "cluster_endpoint" {
  description = "The endpoint for the EKS control plane"
  value       = aws_eks_cluster.cluster.endpoint
}

output "cluster_certificate_authority_data" {
  description = "The Kubernetes cluster certificate authority data"
  value       = aws_eks_cluster.cluster.certificate_authority[0].data
  sensitive   = true
}

output "cluster_iam_role_arn" {
  description = "The ARN of the IAM role for the EKS cluster"
  value       = aws_iam_role.eks_cluster_role.arn
}

output "node_group_iam_role_arn" {
  description = "The ARN of the IAM role for the EKS node group"
  value       = aws_iam_role.node_role.arn
}

output "node_group_name" {
  description = "The name of the EKS node group"
  value       = aws_eks_node_group.nodes.node_group_name
}

output "cloudwatch_log_group_name" {
  description = "The name of the CloudWatch log group"
  value       = aws_cloudwatch_log_group.logs.name
}

output "configure_kubectl" {
  description = "Command to configure kubectl to connect to the cluster"
  value       = "aws eks update-kubeconfig --name ${aws_eks_cluster.cluster.name} --region ${var.aws_region}"
}

output "deployment_commands" {
  description = "Commands to deploy the Super Mario application"
  value = [
    "kubectl apply -f deployment.yaml",
    "kubectl apply -f service.yaml",
    "kubectl apply -f horizontal-pod-autoscaler.yaml",
    "kubectl apply -f network-policy.yaml",
    "# Optional: kubectl apply -f service-monitor.yaml"
  ]
}

output "access_command" {
  description = "Command to get the LoadBalancer URL"
  value       = "kubectl get services mario-service"
}
