# Task 6: Taint a node and schedule a Pod that tolerates it
resource "kubernetes_pod" "tainted_pod" {
  metadata {
    name = "taintedpod"
    labels = {
      "app.kubernetes.io/name" = "taintedpod"
    }
  }

  spec {
    container {
      name  = "taintedpod"
      image = "nginx:1.19"

      resources {
        requests = {
          memory = "64Mi"
          cpu    = "250m"
        }
        limits = {
          memory = "128Mi"
          cpu    = "500m"
        }
      }

      port {
        container_port = 80
      }
    }
    # Toleration to allow scheduling on a node with the specified taint
    toleration {
      key      = "key1"
      operator = "Equal"
      value    = "value1"
      effect   = "NoSchedule"
    }
  }
}
