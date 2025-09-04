variable "trusted_cidrs_ipv4" {
  type = set(string)
  default = []
  description = "IPv4 CIDRs of trusted sources"
}

variable "trusted_cidrs_ipv6" {
  type = set(string)
  default = []
  description = "IPv6 CIDRs of trusted sources"
}

variable "trusted_remote_sgs" {
  type = set(string)
  default = []
  description = "Names of security groups with trusted members"
}

variable "restricted_ssh_sg_name" {
  type = string
  description = "Name for security group that restricts ingress SSH connections only from trusted networks and groups"
  default = "restricted_ssh"
}

variable "allow_ipv6" {
  type = bool
  default = false
  description = "Whether to allow IPv6 traffic"
}