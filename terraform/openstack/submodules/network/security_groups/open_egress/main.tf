resource "openstack_networking_secgroup_v2" "open_egress" {
  name        = var.open_egress_sg_name
  description = "Allow all egress traffic"
}

resource "openstack_networking_secgroup_rule_v2" "open_egress_ipv4" {
  direction         = "egress"
  ethertype         = "IPv4"
  protocol          = null
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.open_egress.id
}

resource "openstack_networking_secgroup_rule_v2" "open_egress_ipv6" {
  count             = var.allow_ipv6 ? 1: 0
  direction         = "egress"
  ethertype         = "IPv6"
  protocol          = null
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.open_egress.id
}