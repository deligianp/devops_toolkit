variable "cluster_sg_name" {
  description = "Name for security group that allows ingress traffic from nodes of the same group"
  type = string
  default = "cluster"
}

variable "jumphosts_sg_name" {
  description = "Name of existing security group of instances that will be trusted as jumphosts"
  type = string
  default = "jumphosts"
}

variable "allow_ipv6" {
  type = bool
  default = false
  description = "Whether to allow IPv6 traffic"
}