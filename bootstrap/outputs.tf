output "bucket_url" {
  description = "The URL of the created bucket"
  value       = google_storage_bucket.default.url
}

output "bucket_name" {
  description = "The name of the bucket"
  value       = google_storage_bucket.default.name
}
