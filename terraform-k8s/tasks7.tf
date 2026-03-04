# Task 7: Create a network policy to restrict traffic to a pod
resource "kubernetes_network_policy" "allow_frontend" {
  metadata {
    name = "allow-frontend"
  }

  spec {
    pod_selector {
      match_labels = {
        app = "web-deploy"
      }
    }

    ingress {
      from {
        pod_selector {
          match_labels = {
            role = "frontend"
          }
        }
      }
    }

    policy_types = ["Ingress"]
  }
}
