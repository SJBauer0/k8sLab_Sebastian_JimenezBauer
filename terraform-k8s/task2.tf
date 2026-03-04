# Task 2: Create a Deployment with 3 replicas running web
resource "kubernetes_deployment" "web_deploy" {
  metadata {
    name = "web-deploy"
  }

  spec {
    replicas = 3
    selector {
      match_labels = {
        app = "web-deploy"
      }
    }

    template {
      metadata {
        labels = {
          app = "web-deploy"
        }
      }

      spec {
        container {
          name  = "web-deploy"
          image = "nginx:1.19"

          port {
            container_port = 80
          }

          resources {
            requests = {
              cpu    = "250m"
              memory = "64Mi"
            }
            limits = {
              cpu    = "500m"
              memory = "128Mi"
            }
          }
        }
      }
    }
  }
}
