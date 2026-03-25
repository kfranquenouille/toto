terraform {
  required_version = ">= 1.0.0"

  backend "gcs" {
    bucket = "beit-cloudrun-tfstate"
    prefix = "terraform/state/staging"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}
