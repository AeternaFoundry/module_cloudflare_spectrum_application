variable "spectrum_applications" {
  description = <<EOT
Map of spectrum_applications, attributes below
Required:
    - dns
    - protocol
    - zone_id
Optional:
    - argo_smart_routing
    - edge_ips
    - ip_firewall
    - origin_direct
    - origin_dns
    - origin_port
    - origin_worker_id
    - proxy_protocol
    - tls
    - traffic_type
    - virtual_network_id
EOT

  type = map(object({
    dns = object({
      name = optional(string)
      type = optional(string)
    })
    protocol           = string
    zone_id            = string
    argo_smart_routing = optional(bool)
    edge_ips = optional(object({
      connectivity = optional(string)
      ips          = optional(list(string))
      type         = optional(string)
    }))
    ip_firewall   = optional(bool)
    origin_direct = optional(list(string))
    origin_dns = optional(object({
      name = optional(string)
      ttl  = optional(number)
      type = optional(string)
    }))
    origin_port        = optional(any)
    origin_worker_id   = optional(string)
    proxy_protocol     = optional(string)
    tls                = optional(string)
    traffic_type       = optional(string)
    virtual_network_id = optional(string)
  }))
}

