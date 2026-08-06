resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.vm_name
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  network_interface_ids = [
    var.nic_id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }

  #################################################
  # Dynamic Block
  #################################################

  dynamic "identity" {
  for_each = var.enable_identity ? [1] : []
  content {
    type = "SystemAssigned"
  }
}

  #################################################
  # Lifecycle
  #################################################

  lifecycle {
    create_before_destroy = true
    ignore_changes = [
      tags
    ]
    prevent_destroy = false
  }

  tags = {
    Environment = "Dev"
    ManagedBy = "Terraform"
  }
}