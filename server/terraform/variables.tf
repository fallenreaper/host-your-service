
variable "proxmox_instance_url" {
  description = "URL of the Proxmox instance"
  type        = string
  default     = "https://proxmox.local:8006/"
}

variable "clone_vm_id" {
  description = "VM ID of the Ubuntu Template on Proxmox to clone"
  type        = number
  default     = 102
}

variable "api_token_id" {
  # Provided in Env File.
  description = "Proxmox API token ID"
  type        = string
  sensitive   = true
}

variable "api_token_secret" {
  # Provided in Env File.
  description = "Proxmox API token secret"
  type        = string
  sensitive   = true
}

variable "cpu_count" {
  description = "Number of CPU cores for the VM"
  type        = number
  default     = 2
}

variable "memory" {
  description = "Amount of memory (in MB) for the VM"
  type        = number
  default     = 2048
}

variable "hd_size" {
  description = "Size of the hard disk (in GB) for the VM"
  type        = number
  default     = 20
}

variable "name" {
  description = "Name of the VM"
  type        = string
  default     = "terraform-ubuntu"
}

variable "node_name" {
  description = "Name of the Proxmox node where the VM will be created"
  type        = string
  default     = "proxmox"
}
