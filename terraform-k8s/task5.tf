# Task 5: Schedule a pod on a specific node using nodeSelector (disktype: ssd)
resource "kubernetes_pod" "nginx_pod_ssd" {
  metadata {
    name = "nginxpod-ssd"
    labels = {
      "app.kubernetes.io/name" = "nginxpod"
    }
  }

  spec {
    container {
      name  = "nginxpod"
      image = "nginx"
      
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

      port {
        container_port = 80
      }
    }

    node_selector = {
      disktype = "ssd"
    }
  }
}