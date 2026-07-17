resource "openstack_objectstorage_container_v1" "notes" {
  region        = "RegionOne"
  name          = "${var.instance_name}-notes"
  force_destroy = true
}