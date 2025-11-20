locals {
  nsg_name       = "${var.project}-nsg"
  pip_name       = "${var.project}-pip"
  nic_name       = "${var.project}-nic"
  vm_name        = "${var.project}-vm"
  data_disk_name = "${var.project}-data-disk"

  tags = var.default_tags
}