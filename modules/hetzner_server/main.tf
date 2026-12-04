resource "hcloud_primary_ip" "ipv4" {
  name        = coalesce(var.primary_ip_name, "${var.name}-ipv4")
  type        = "ipv4"
  location    = var.hcloud_location
  auto_delete = false
}

resource "hcloud_server" "this" {
  name         = var.name
  image        = var.hcloud_image
  server_type  = var.hcloud_server_type
  location     = var.hcloud_location
  user_data    = var.init_user_data
  firewall_ids = [var.firewall_id]
  ssh_keys     = [var.ssh_key_id]

  public_net {
    ipv4_enabled = true
    ipv4         = hcloud_primary_ip.ipv4.id
    ipv6_enabled = true
  }

  lifecycle {
    ignore_changes = [user_data, ssh_keys]
  }
}
