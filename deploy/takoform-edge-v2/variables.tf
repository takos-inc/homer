variable "project_name" {
  description = "Unique resource-name prefix for this Homer installation in the target Edge Space."
  type        = string
  default     = "homer"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,50}[a-z0-9]$", var.project_name))
    error_message = "project_name must be 3-52 lowercase letters, numbers, or hyphens, starting with a letter and ending with a letter or number."
  }
}

variable "site_title" {
  description = "Main title displayed in the Homer dashboard header."
  type        = string
  default     = "My Dashboard"
  nullable    = false

  validation {
    condition     = length(var.site_title) <= 120
    error_message = "site_title must be at most 120 characters."
  }
}

variable "site_subtitle" {
  description = "Subtitle displayed alongside the Homer dashboard title."
  type        = string
  default     = "Personal Startpage"
  nullable    = false

  validation {
    condition     = length(var.site_subtitle) <= 120
    error_message = "site_subtitle must be at most 120 characters."
  }
}

# ---------------------------------------------------------------------------
# Immutable Worker/2.0.0 code and static asset manifests
# ---------------------------------------------------------------------------

variable "worker_manifest_url" {
  description = "Public HTTPS URL of the Worker/2.0.0 code JSON manifest (direct HTTP 200, zero redirects, identity encoding)."
  type        = string
  default     = "https://raw.githubusercontent.com/takos-inc/homer/00b31225d2b05244731a23384aba72b725b759bb/deploy/takoform-edge-v2/artifacts/worker-manifest.json"
  nullable    = false

  validation {
    condition = (
      length(var.worker_manifest_url) <= 8192 &&
      can(regex("^https://[A-Za-z0-9][A-Za-z0-9.-]*\\.[A-Za-z0-9-]+(/[^?#[:space:]]*)?$", var.worker_manifest_url)) &&
      !can(regex("^https://[0-9]+(\\.[0-9]+){3}(/|$)", var.worker_manifest_url)) &&
      !can(regex("^https://[^/:?#]+\\.(localhost|local|internal|lan|home\\.arpa|test|invalid|example)(/|$)", lower(var.worker_manifest_url)))
    )
    error_message = "worker_manifest_url must be a public-DNS https URL with no port, credentials, query, or fragment."
  }
}

variable "worker_manifest_sha256" {
  description = "Lowercase 64-hex SHA-256 digest of the Worker/2.0.0 code JSON manifest bytes."
  type        = string
  default     = "2b3223e2515d65a54b31c58852807db5c1b4ff0f2b97584efb28e9d4f50e882a"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.worker_manifest_sha256))
    error_message = "worker_manifest_sha256 must be a 64-character lowercase hexadecimal SHA-256 digest."
  }
}

variable "assets_manifest_url" {
  description = "Public HTTPS URL of the Worker/2.0.0 static assets JSON manifest (direct HTTP 200, zero redirects, identity encoding)."
  type        = string
  default     = "https://raw.githubusercontent.com/takos-inc/homer/62b54f1876d296e9ba621d657f42d7018888f594/deploy/takoform-edge-v1/artifacts/assets-manifest.json"
  nullable    = false

  validation {
    condition = (
      length(var.assets_manifest_url) <= 8192 &&
      can(regex("^https://[A-Za-z0-9][A-Za-z0-9.-]*\\.[A-Za-z0-9-]+(/[^?#[:space:]]*)?$", var.assets_manifest_url)) &&
      !can(regex("^https://[0-9]+(\\.[0-9]+){3}(/|$)", var.assets_manifest_url)) &&
      !can(regex("^https://[^/:?#]+\\.(localhost|local|internal|lan|home\\.arpa|test|invalid|example)(/|$)", lower(var.assets_manifest_url)))
    )
    error_message = "assets_manifest_url must be a public-DNS https URL with no port, credentials, query, or fragment."
  }
}

variable "assets_manifest_sha256" {
  description = "Lowercase 64-hex SHA-256 digest of the Worker/2.0.0 static assets JSON manifest bytes."
  type        = string
  default     = "d1b2b60456b7c8d9f326fb52de2df71a18c5c84f28d271d51467a5298116b256"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9a-f]{64}$", var.assets_manifest_sha256))
    error_message = "assets_manifest_sha256 must be a 64-character lowercase hexadecimal SHA-256 digest."
  }
}
