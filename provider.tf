terraform {
  required_providers {
    proxmox = {
      source = "telmate/proxmox"
      version = "3.0.2-rc07"
    }
  }
}

provider "proxmox" {
  pm_api_url      = "https://192.168.0.100:8006/api2/json"
  pm_user = "root@pam"
  pm_password     = var.password
  pm_tls_insecure = true
}