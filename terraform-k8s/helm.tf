resource "helm_release" "podinfo" {
  name             = "podinfo"
  repository       = "https://stefanprodan.github.io/podinfo"
  chart            = "podinfo"
  namespace        = "tf-helm"
  create_namespace = true

  set {
    name  = "replicaCount"
    value = "2"
  }
  set {
    name  = "ui.message"
    value = "Deploye par Terraform"
  }
}
