variable "zone_id" {
  type        = string
  description = "Cloudflare zone ID the record belongs to"
}

variable "name" {
  type        = string
  description = "DNS record name (e.g. sub → sub.domain.tld; @ for the apex)"
}

variable "type" {
  type        = string
  description = "DNS record type (e.g. A, AAAA, CNAME, MX, TXT)"
}

variable "value" {
  type        = string
  description = "Record content (IP address, target hostname, text)"
}

variable "priority" {
  type        = number
  description = "Priority for MX, SRV and URI records (ignored by other types)"
}

variable "proxied" {
  type        = bool
  description = "Route through the Cloudflare proxy (orange cloud)"
}

variable "ttl" {
  type        = number
  description = "TTL in seconds (ignored when proxied)"

  validation {
    condition     = var.ttl >= 60 && var.ttl <= 86400
    error_message = "ttl must be between 60 and 86400 seconds"
  }
}
