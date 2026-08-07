rgs = {
  rg1 = {
    rg_name  = "rudra-prod-rg"
    location = "westus2"
  }

    rg2 = {
    rg_name  = "rudra-prod-rg420"
    location = "westus2"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "rudra-prod-vnet"
    location      = "westus2"
    rg_name       = "rudra-prod-rg"
    address_space = ["10.0.0.0/16"]
  }
    vnet2 = {
    vnet_name     = "rudra-prod-vnetbaba22"
    location      = "westus2"
    rg_name       = "rudra-prod-rg"
    address_space = ["10.11.0.0/16"]
  }
}
subnets = {
  subnet1 = {

    subnet_name      = "rudra-prod-frontend-subnet"
    rg_name          = "rudra-prod-rg"
    vnet_name        = "rudra-prod-vnet"
    address_prefixes = ["10.0.1.0/24"]

  }

  subnet2 = {

    subnet_name      = "rudra-prod-backend-subnet"
    rg_name          = "rudra-prod-rg"
    vnet_name        = "rudra-prod-vnet"
    address_prefixes = ["10.0.2.0/24"]

  }

    subnet3 = {

    subnet_name      = "rudra-prod-backend-subnet9211"
    rg_name          = "rudra-prod-rg"
    vnet_name        = "rudra-prod-vnet"
    address_prefixes = ["10.0.3.0/24"]

  }
}

pips = {
  pip1 = {
    pip_name          = "prod-pip1"
    rg_name           = "rudra-prod-rg"
    location          = "westus2"
    allocation_method = "Static"
  }

  pip2 = {
    pip_name          = "prod-pip2"
    rg_name           = "rudra-prod-rg"
    location          = "westus2"
    allocation_method = "Static"
  }
}

vms = {
  vm1 = {
    nic_name       = "prod-nic1"
    location       = "westus2"
    rg_name        = "rudra-prod-rg"
    vm_name        = "rudra-prod-frontend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "rudradevops"
    admin_password = "rudra@220900"
    subnet_name    = "rudra-prod-frontend-subnet"
    vnet_name      = "rudra-prod-vnet"
    pip_name       = "prod-pip1"

  }

    vm2 = {
    nic_name       = "prod-nic2"
    location       = "westus2"
    rg_name        = "rudra-prod-rg"
    vm_name        = "rudra-prod-backend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "rudradevops"
    admin_password = "rudra@220900"
    subnet_name    = "rudra-prod-backend-subnet"
    vnet_name      = "rudra-prod-vnet"
    pip_name       = "prod-pip2"

  }
}
