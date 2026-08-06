locals {
  vm_count = [
    "countvm1",
    "countvm2",
    "countvm3"
  ]

  vm_each = {
    app1 = "Standard_B2s"
    app2 = "Standard_B2s"
    app3 = "Standard_D2s_v3"
  }
}