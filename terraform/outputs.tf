output "coder_service_ip" {
  value = kubernetes_service.coder_lb.status[0].load_balancer[0].ingress[0].ip
}

output "coder_url" {
  value = "http://${kubernetes_service.coder_lb.status[0].load_balancer[0].ingress[0].ip}"
}
