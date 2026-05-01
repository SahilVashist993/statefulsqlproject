resource "kubernetes_deployment" "web" {
  metadata {
    name = "web-app"
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "web"
      }
    }

    template {
      metadata {
        labels = {
          app = "web"
        }
      }

      spec {
        container {
          name  = "web"
          image = "nginx:1.25"

          env {
            name  = "DB_HOST"
            value = "mysql-service"
          }

          env {
            name  = "DB_USER"
            value = "root"
          }

          env {
            name  = "DB_PASSWORD"
            value = "rootpassword"
          }

          env {
            name  = "DB_NAME"
            value = "appdb"
          }

          port {
            container_port = 8080
          }
        }
      }
    }
  }
}