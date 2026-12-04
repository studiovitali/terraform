output "ipv4_address" {
  description = "Primary public IPv4 address of the host"
  value       = hcloud_server.this.ipv4_address
}

output "ipv6_address" {
  description = "Primary public IPv6 address of the host"
  value       = hcloud_server.this.ipv6_address
}

output "primary_ip_id" {
  description = "ID of the reserved primary IPv4"
  value       = hcloud_primary_ip.ipv4.id
}