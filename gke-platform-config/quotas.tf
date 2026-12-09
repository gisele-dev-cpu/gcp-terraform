resource "kubernetes_resource_quota_v1" "team_baseline" {
  for_each = toset(["payments", "customer-portal"])

  metadata {
    name      = "team-baseline"
    namespace = each.value
  }

  spec {
    hard = {
      pods              = "20"
      "requests.cpu"    = "2"
      "requests.memory" = "4Gi"
    }
  }
}
