output "instance_names" {
  value = openstack_compute_instance_v2.cloud_notes[*].name
}

output "instance_ips" {
  value = openstack_compute_instance_v2.cloud_notes[*].access_ip_v4
}

output "floating_ip" {
  value = openstack_networking_floatingip_v2.cloud_notes_fip.address
}