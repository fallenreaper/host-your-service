terraform {
  required_version = ">= 1.6.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.111" 
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_instance_url
  api_token = "${var.api_token_id}=${var.api_token_secret}"
  insecure  = true 
}

resource "proxmox_virtual_environment_vm" "vm" {
  name      = var.name
  node_name = var.node_name

  clone {
    vm_id = var.clone_vm_id # VM ID of Ubuntu Template on Proxmmox.
    full  = true
  }

  agent {
    enabled = true
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 32 
  }

  initialization {
    user_account {
      username = "ubuntu"
      keys     = [file("~/.ssh/id_ed25519.pub")]
    }
    
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  cpu {
    type  = "host"
    cores = var.cpu_count
  }

  memory {
    dedicated = var.memory
  }

  network_device {
    bridge = "vmbr0"
  }
}
