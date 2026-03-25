terraform {
  backend "gcs" {
    # Bucket name will be passed via -backend-config="bucket=..." in CI/CD
    prefix = "terraform/state/dev"
  }
}
