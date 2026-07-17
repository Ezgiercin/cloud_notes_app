resource "openstack_networking_port_v2" "cloud_notes_port" {
  count      = var.instance_count
  name       = "${var.instance_name}-port-${count.index + 1}"
  network_id = data.openstack_networking_network_v2.cloud_notes_net.id

  security_group_ids = [
    openstack_networking_secgroup_v2.cloud_notes_sg.id
  ]
}

data "openstack_networking_network_v2" "cloud_notes_net" {
  name = var.network_name
}

resource "openstack_compute_instance_v2" "cloud_notes" {
  count       = var.instance_count
  name        = "${var.instance_name}-${count.index + 1}"
  image_name  = var.image_name
  flavor_name = var.flavor_name
  key_pair    = var.key_pair_name

  network {
    port = openstack_networking_port_v2.cloud_notes_port[count.index].id
  }

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    auth_url = "https://10.32.4.29:5000/v3"
    application_credential_id     = openstack_identity_application_credential_v3.cloud_notes.id
    application_credential_secret = openstack_identity_application_credential_v3.cloud_notes.secret
    region_name                   = "RegionOne"
    container_name                = openstack_objectstorage_container_v1.notes.name
  })

}