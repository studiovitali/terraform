output "record_id" {
  description = "Cloudflare DNS record ID"
  value       = cloudflare_dns_record.this.id
}
