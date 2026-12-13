resource "google_artifact_registry_repository" "stmsn" {
  repository_id = "stmsn"
  location      = var.region
  project       = var.project_id
  format        = "DOCKER"

  # Live: keeps the 2 most recent versions, deletes anything older than 7d.
  cleanup_policy_dry_run = false

  cleanup_policies {
    id     = "keep-recent-2"
    action = "KEEP"
    most_recent_versions {
      keep_count = 2
    }
  }

  cleanup_policies {
    id     = "delete-older"
    action = "DELETE"
    condition {
      tag_state  = "ANY"
      older_than = "7d"
    }
  }
}
