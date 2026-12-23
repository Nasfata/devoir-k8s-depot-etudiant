variable "kube_context" {
  description = "docker-desktop ou rancher-desktop"
  type        = string
  default     = "docker-desktop"
}

variable "replicas" {
  type    = number
  default = 2
}

variable "image_tag" {
  type    = string
  default = "1.27"
}
