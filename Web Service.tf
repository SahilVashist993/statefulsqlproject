resource "kubernetes_service" "web" {
  metadata {
    name = "web-service"
  }

  spec {
    selector = {
      app = "web"
    }

    port {
      port        = 80
      target_port = 8080
    }

    type = "NodePort"
  }
}
