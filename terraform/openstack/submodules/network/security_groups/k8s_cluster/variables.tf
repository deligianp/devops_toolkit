variable "k8s_cluster_sg_name" {
  description = "Name for security group that allows IPIP traffic between Kubernetes nodes"
  type = string
  default = "k8s_cluster"
}