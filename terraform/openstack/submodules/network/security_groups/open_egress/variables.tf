variable "open_egress_sg_name" {
  description = "Open egress security group name"
  type = string
  default = "open_egress"
}

variable "allow_ipv6" {
  type = bool
  default = false
  description = "Whether to allow IPv6 egress traffic"
}