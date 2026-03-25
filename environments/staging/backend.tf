terraform {
  backend "gcs" {
    prefix = "terraform/state/staging"
  }
}
