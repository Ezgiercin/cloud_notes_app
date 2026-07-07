resource "openstack_networking_floatingip_v2" "cloud_notes_fip" {
  pool = var.external_network_name
}

resource "openstack_networking_floatingip_associate_v2" "cloud_notes_fip_assoc" {
  floating_ip = openstack_networking_floatingip_v2.cloud_notes_fip.address
  port_id     = openstack_compute_instance_v2.cloud_notes[0].network[0].port
}