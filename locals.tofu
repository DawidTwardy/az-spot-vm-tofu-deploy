locals {
  project_name = var.project

  tags = merge(var.default_tags, {
    project = local.project_name
  })

  vnet_name = "azpkbc-vnet"
  nat_name = "azpkbc-nat"
  nat_pip_name = "azpkbc-nat-pip"

  subnet_az = {
    a = "1"
    b = "2"
    c = "3"
  }
}
