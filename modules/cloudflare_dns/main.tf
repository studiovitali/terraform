resource "cloudflare_dns_record" "this" {
  zone_id  = var.zone_id
  name     = var.name
  type     = var.type
  content  = var.value
  proxied  = var.proxied
  ttl      = var.proxied ? 1 : var.ttl
  priority = var.priority
}
