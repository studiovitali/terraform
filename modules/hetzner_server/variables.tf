variable "name" {
  type        = string
  description = "Unique host name"
}

variable "ssh_key_id" {
  type        = number
  description = "ID of the shared Hetzner SSH key"
}

variable "firewall_ids" {
  type        = list(number)
  description = "IDs of the Hetzner firewalls to attach"

  validation {
    condition     = length(var.firewall_ids) > 0
    error_message = "At least one firewall ID is required."
  }
}

variable "server_type" {
  type        = string
  description = "Hetzner server type (e.g. cx22)"
}

variable "image" {
  type        = string
  description = "OS image to boot (e.g. debian-13)"
}

variable "location" {
  type        = string
  description = "Hetzner location (fsn1, nbg1, hel1, ash1)"
  validation {
    condition     = contains(["fsn1", "nbg1", "hel1", "ash1"], var.location)
    error_message = "location must be one of fsn1, nbg1, hel1, ash1"
  }
}

variable "user_data" {
  type        = string
  description = "Pre-rendered cloud-init user data (optional)"
}
