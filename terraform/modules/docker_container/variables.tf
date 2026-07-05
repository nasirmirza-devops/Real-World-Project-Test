variable "image_name" {
  type        = string
  description = "Docker image name with tag"
  default     = "nginx:latest"
}

variable "container_name" {
  type        = string
  description = "Name of the docker container"
}

variable "external_port" {
  type        = number
  description = "Web traffic routing external port"
  default     = 8080
}