# bronze, lake and meta are world-readable and listable (see the allUsers viewer
# bindings in iam.tf). Anything written to them is public: no secrets, no state.
module "meta" {
  source      = "./modules/gcs_bucket"
  name        = "stmsn-meta"
  project     = var.project_id
  location    = var.region
  versioning  = true
  public_read = true
}

module "bronze" {
  source      = "./modules/gcs_bucket"
  name        = "stmsn-bronze"
  project     = var.project_id
  location    = var.region
  public_read = true
}

module "silver" {
  source   = "./modules/gcs_bucket"
  name     = "stmsn-silver"
  project  = var.project_id
  location = var.region
}

module "gold" {
  source   = "./modules/gcs_bucket"
  name     = "stmsn-gold"
  project  = var.project_id
  location = var.region
}

module "lake" {
  source      = "./modules/gcs_bucket"
  name        = "stmsn-lake"
  project     = var.project_id
  location    = var.region
  public_read = true
}
