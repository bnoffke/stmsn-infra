variable "name" {
  type = string
}

variable "project" {
  type = string
}

variable "location" {
  type = string
}

variable "versioning" {
  type    = bool
  default = false
}

variable "keep_versions" {
  type    = number
  default = 10
}

# Only permits public access and enables CORS; the allUsers grant itself is an
# IAM binding in the root module.
variable "public_read" {
  type    = bool
  default = false
}
