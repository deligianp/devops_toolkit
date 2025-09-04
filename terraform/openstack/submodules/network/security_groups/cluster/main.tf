resource "openstack_networking_secgroup_v2" "cluster" {
  name        = var.cluster_sg_name
  description = "Allow all ingress traffic from cluster nodes and jumphosts"
}

data "openstack_networking_secgroup_v2" "jumphosts" {
  name = var.jumphosts_sg_name
}

resource "openstack_networking_secgroup_rule_v2" "intracluster_ipv4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = null
  remote_group_id   = openstack_networking_secgroup_v2.cluster.id
  security_group_id = openstack_networking_secgroup_v2.cluster.id
}

resource "openstack_networking_secgroup_rule_v2" "jumphost_access_ipv4" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = null
  remote_group_id   = data.openstack_networking_secgroup_v2.jumphosts.id
  security_group_id = openstack_networking_secgroup_v2.cluster.id
}

resource "openstack_networking_secgroup_rule_v2" "intracluster_ipv6" {
  count             = var.allow_ipv6? 1: 0
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = null
  remote_group_id   = openstack_networking_secgroup_v2.cluster.id
  security_group_id = openstack_networking_secgroup_v2.cluster.id
}

resource "openstack_networking_secgroup_rule_v2" "jumphost_access_ipv6" {
  count             = var.allow_ipv6? 1: 0
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = null
  remote_group_id   = data.openstack_networking_secgroup_v2.jumphosts.id
  security_group_id = openstack_networking_secgroup_v2.cluster.id
}