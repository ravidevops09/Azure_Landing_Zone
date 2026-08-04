rgs = {
  rg1 = {
    rg_name  = "rudra-rg"
    location = "eastus2"
  }

    rg3 = {
    rg_name  = "rudra-rg3"
    location = "eastus2"
  }
      rg420 = {
    rg_name  = "rudra-rg420"
    location = "eastus2"
  }

        rg66 = {
    rg_name  = "rudra-rg66"
    location = "eastus2"
  }
}

vnets = {
  vnet22 = {
    vnet_name     = "rudra-vnet22"
    location      = "eastus2"
    rg_name       = "rudra-rg"
    address_space = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet1 = {

    subnet_name      = "rudra-frontend-subnet"
    rg_name          = "rudra-rg"
    vnet_name        = "rudra-vnet"
    address_prefixes = ["10.0.1.0/24"]

  }

  subnet2 = {

    subnet_name      = "rudra-backend-subnet"
    rg_name          = "rudra-rg"
    vnet_name        = "rudra-vnet"
    address_prefixes = ["10.0.2.0/24"]

  }
}

pips = {
  pip1 = {
    pip_name          = "pip1"
    rg_name           = "rudra-rg"
    location          = "eastus2"
    allocation_method = "Static"
  }

  pip2 = {
    pip_name          = "pip2"
    rg_name           = "rudra-rg"
    location          = "eastus2"
    allocation_method = "Static"
  }
}

vms = {
  vm1 = {
    nic_name       = "nic1"
    location       = "eastus2"
    rg_name       = "rudra-rg"
    vm_name        = "lado-frontend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "ladodevops"
    admin_password = "lado@220900"
   subnet_name    = "lado-frontend-subnet"
    vnet_name      = "lado-vnet"
    pip_name       = "pip1"

  }

  vm2 = {
    nic_name       = "nic2"
    location       = "eastus2"
    rg_name        = "lado-rg"
    vm_name        = "lado-backend-vm"
    size           = "Standard_D2s_v3"
    admin_username = "ladodevops"
    admin_password = "lado@220900"
    subnet_name    = "lado-backend-subnet"
  vnet_name      = "lado-vnet"
    pip_name       = "pip2"

  }
}

kvs = {
  kv1 = {
    kv_name             = "kv1"
    location            = "eastus2"
    resource_group_name = "lado-rg"

  }

  kv2 = {
    kv_name             = "kv2"
    location            = "eastus2"
    resource_group_name = "lado-rg"

  }
}
