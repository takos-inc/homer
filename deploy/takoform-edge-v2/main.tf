terraform {
  required_version = ">= 1.11.0"

  required_providers {
    edge = {
      source  = "registry.opentofu.org/takos-inc/edge"
      version = "~> 2.0"
    }
  }
}

locals {
  worker_artifact = {
    url    = var.worker_manifest_url
    sha256 = var.worker_manifest_sha256
  }

  assets_artifact = {
    url    = var.assets_manifest_url
    sha256 = var.assets_manifest_sha256
  }

  worker_vars = {
    SITE_TITLE    = trimspace(var.site_title)
    SITE_SUBTITLE = trimspace(var.site_subtitle)
  }
}

resource "edge_worker" "worker" {
  name = var.project_name

  spec = {
    compatibility_date = "2026-07-16"
    code = {
      manifest = local.worker_artifact
    }
    assets = {
      manifest           = local.assets_artifact
      binding            = "ASSETS"
      run_worker_first   = true
      html_handling      = "auto-trailing-slash"
      not_found_handling = "single_page_application"
    }
    vars             = local.worker_vars
    required_secrets = []
  }
}
