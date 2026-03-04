# Task 4: Create a ConfigMap
resource "kubernetes_config_map" "config_map" {
  metadata {
    name = "config-map"
  }

  data = {
    key = "web-deploy"
    ENV = "prod"
  }
}