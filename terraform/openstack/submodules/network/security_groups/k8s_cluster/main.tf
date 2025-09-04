resource "openstack_networking_secgroup_v2" "k8s_cluster" {
  name        = var.k8s_cluster_sg_name
  description = "Allow IPIP traffic between Kubernetes cluster nodes"
}

resource "openstack_networking_secgroup_rule_v2" "k8s_ipip" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = 4
  remote_group_id   = openstack_networking_secgroup_v2.k8s_cluster.id
  security_group_id = openstack_networking_secgroup_v2.k8s_cluster.id
}
