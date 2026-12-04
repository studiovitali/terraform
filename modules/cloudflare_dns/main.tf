resource "cloudflare_dns_record" "this" {
  zone_id  = var.zone_id
  name     = var.record_name
  type     = var.record_type
  content  = var.record_value
  proxied  = var.cloudflare_proxied
  ttl      = var.cloudflare_proxied ? 1 : var.record_ttl
  priority = var.priority
}
