resource "openstack_networking_secgroup_v2" "cloud_notes_sg" {
  name        = "cloud-notes-sg"
  description = "Security group for Cloud Notes App"
}

resource "openstack_networking_secgroup_rule_v2" "ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.cloud_notes_sg.id
}

resource "openstack_networking_secgroup_rule_v2" "http_app" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 5000
  port_range_max    = 5000
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.cloud_notes_sg.id
}


resource "openstack_identity_application_credential_v3" "cloud_notes" {
  name        = "${var.instance_name}-credentials"
  description = "Credentials used by the Cloud Notes application"
}