resource "cloudflare_spectrum_application" "spectrum_applications" {
  for_each = var.spectrum_applications

  dns                = each.value.dns
  protocol           = each.value.protocol
  zone_id            = each.value.zone_id
  argo_smart_routing = each.value.argo_smart_routing
  edge_ips           = each.value.edge_ips
  ip_firewall        = each.value.ip_firewall
  origin_direct      = each.value.origin_direct
  origin_dns         = each.value.origin_dns
  origin_port        = each.value.origin_port
  origin_worker_id   = each.value.origin_worker_id
  proxy_protocol     = each.value.proxy_protocol
  tls                = each.value.tls
  traffic_type       = each.value.traffic_type
  virtual_network_id = each.value.virtual_network_id
}

