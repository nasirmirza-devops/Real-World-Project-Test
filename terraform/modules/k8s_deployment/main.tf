terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.26.0"
    }
  }
}

resource "kubernetes_deployment" "app_dep" {
  metadata {
    name = var.deployment_name
    labels = { app = "enterprise-service" }
  }

  spec {
    replicas = var.replicas
    selector { match_labels = { app = "enterprise-service" } }

    template {
      metadata { labels = { app = "enterprise-service" } }
      spec {
        container {
          image = "nginx:latest"
          name  = "web-node"
          port { container_port = 80 }
        }
      }
    }
  }
}

resource "kubernetes_service" "app_svc" {
  metadata { name = "${var.deployment_name}-service" }
  spec {
    selector  = kubernetes_deployment.app_dep.spec[0].template[0].metadata[0].labels
    type      = "NodePort"
    port {
      port        = 80
      target_port = 80
      node_port   = var.node_port
    }
  }
}