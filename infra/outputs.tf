output "bucket_name" {
  value = aws_s3_bucket.landing.id
}

output "s3_object_url" {
  value = "${var.floci_endpoint}/${aws_s3_bucket.landing.id}/index.html"
}

output "website_endpoint" {
  value = aws_s3_bucket_website_configuration.landing.website_endpoint
}
