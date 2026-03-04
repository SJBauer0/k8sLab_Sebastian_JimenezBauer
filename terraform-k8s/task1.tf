# Task 1: Write a YAML file to create a POD running ngnix
resource "kubernetes_pod" "nginx_pod" {
  metadata {
    name = "nginxpod"
    labels = {
      "app.kubernetes.io/name" = "nginxpod"
    }
  }

  spec {
    container {
      name  = "nginxpod"
      image = "nginx"

      port {
        container_port = 80
      }

      resources {
        requests = {
          cpu    = "128m"
          memory = "128Mi"
        }
        limits = {
          cpu    = "500m"
          memory = "250Mi"
        }
      }
    }
  }
}