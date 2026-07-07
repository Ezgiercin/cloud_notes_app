variable "instance_name" {
  default = "cloud-notes-app"
}

variable "instance_count" {
  default = 1
}

variable "image_name" {
  default = "ubuntu-24.04-noble-server-cloud-image-amd64"
}

variable "flavor_name" {
  default = "m1.small"
}

variable "network_name" {
  default = "CloudComp15-net"
}

variable "key_pair_name" {
  default = "cloudcomp15-k8s-key"
}

variable "external_network_name" {
  default = "ext_net"
}