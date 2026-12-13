resource "google_storage_bucket" "this" {
  name     = var.name
  project  = var.project
  location = var.location

  uniform_bucket_level_access = true
  public_access_prevention    = var.public_read ? "inherited" : "enforced"

  versioning { enabled = var.versioning }

  dynamic "lifecycle_rule" {
    for_each = var.versioning ? [1] : []
    content {
      condition { num_newer_versions = var.keep_versions }
      action { type = "Delete" }
    }
  }

  # Lets browser clients (DuckDB-WASM) make ranged reads.
  dynamic "cors" {
    for_each = var.public_read ? [1] : []
    content {
      origin = ["*"]
      method = ["GET", "HEAD"]
      response_header = [
        "Range", "Content-Range", "Accept-Ranges", "Content-Length",
        "Content-Type", "ETag", "Last-Modified",
      ]
      max_age_seconds = 3600
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}
