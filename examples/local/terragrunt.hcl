include "provider" {
	path = find_in_parent_folders("provider.hcl")
}

terraform {
	source = "../.."
}

locals {
	Eth0SubnetId = "example-subnet0-id"
	Eth1SubnetId = "example-subnet1-id"
	Eth2SubnetId = "example-subnet2-id"
	ResourceGroupName = "example-rg-name"
	SshKeyName= "example-key-name"
}

inputs = {
	Eth0SubnetId = local.Eth0SubnetId
	Eth1SubnetId = local.Eth1SubnetId
	Eth2SubnetId = local.Eth2SubnetId
	ResourceGroupName = local.ResourceGroupName
	SshKeyName = local.SshKeyName
}
