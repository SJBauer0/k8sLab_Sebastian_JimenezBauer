# Task 3: Create service to expose a Deployment internally (ClusterIP)
resource "kubernetes_service" "web_service" {
  metadata {
    name = "web-service"
  }

  spec {
    selector = {
      # Select pods with the "app" label matching the deployment's template
      app = kubernetes_deployment.web_deploy.spec[0].template[0].metadata[0].labels["app"]
    }

    port {
      port        = 80
      target_port = 80
    }

    type = "ClusterIP"
  }
}
