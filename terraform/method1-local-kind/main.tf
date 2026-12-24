locals {
  environments = toset(["dev", "qa", "perf", "uat", "pre-prod", "prod"])
}

resource "kubernetes_namespace" "cap02_envs" {
  for_each = local.environments

  metadata {
    name = "cap02-${each.key}"
    labels = {
      project     = "cap02-fintech-java"
      environment = each.key
      managed-by  = "terraform"
      owner       = "srinutechguru"
    }
  }
}
