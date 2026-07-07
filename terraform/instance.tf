resource "openstack_compute_instance_v2" "cloud_notes" {
  count       = var.instance_count
  name        = "${var.instance_name}-${count.index + 1}"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  key_pair    = var.key_pair_name

  security_groups = [
    openstack_networking_secgroup_v2.cloud_notes_sg.name
  ]

  network {
    name = var.network_name
  }

  user_data = file("${path.module}/cloud-init.yaml")
}