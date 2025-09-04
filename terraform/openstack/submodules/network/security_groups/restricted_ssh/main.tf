data "openstack_networking_secgroup_v2" "trusted_sgs" {
  for_each = var.trusted_remote_sgs
  name     = each.key
}

resource "openstack_networking_secgroup_v2" "restricted_ssh_sg" {
  name        = var.restricted_ssh_sg_name
  description = "Allow SSH access only from trusted networks and security groups"
}

resource "openstack_networking_secgroup_rule_v2" "trusted_groups_ipv4" {
  for_each          = data.openstack_networking_secgroup_v2.trusted_sgs
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22      # or "tcp" and add ports if you want to constrain
  remote_group_id   = each.value.id
  security_group_id = openstack_networking_secgroup_v2.restricted_ssh_sg.id
}

resource "openstack_networking_secgroup_rule_v2" "trusted_cidrs_ipv4" {
  for_each          = var.trusted_cidrs_ipv4
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = each.value
  security_group_id = openstack_networking_secgroup_v2.restricted_ssh_sg.id
}

resource "openstack_networking_secgroup_rule_v2" "trusted_groups_ipv6" {
  for_each          = var.allow_ipv6 ? data.openstack_networking_secgroup_v2.trusted_sgs : {}
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_group_id   = each.value.id
  security_group_id = openstack_networking_secgroup_v2.restricted_ssh_sg.id
}

resource "openstack_networking_secgroup_rule_v2" "trusted_cidrs_ipv6" {
  for_each          = var.allow_ipv6 ? var.trusted_cidrs_ipv6 : toset([])
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = each.value
  security_group_id = openstack_networking_secgroup_v2.restricted_ssh_sg.id
}