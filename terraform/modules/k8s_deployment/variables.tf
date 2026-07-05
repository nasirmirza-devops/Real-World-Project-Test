variable "deployment_name" {
  type    = string
  default = "enterprise-app-deployment"
}

variable "replicas" {
  type    = number
  default = 2
}

variable "node_port" {
  type    = number
  default = 30080
}