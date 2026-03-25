output "bucket_name" {
  description = "The name of the created GCS bucket."
  value       = google_storage_bucket.tfstate.name
}

output "bucket_url" {
  description = "The URI of the bucket."
  value       = google_storage_bucket.tfstate.url
}
