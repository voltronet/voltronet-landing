resource "aws_s3_bucket" "landing" {
  bucket = var.bucket_name
}

resource "aws_s3_bucket_website_configuration" "landing" {
  bucket = aws_s3_bucket.landing.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

resource "aws_s3_bucket_public_access_block" "landing" {
  bucket = aws_s3_bucket.landing.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.landing.id
  key          = "index.html"
  source       = "${path.module}/../index.html"
  etag         = filemd5("${path.module}/../index.html")
  content_type = "text/html; charset=utf-8"
}

resource "aws_s3_bucket_policy" "landing_public_read" {
  bucket = aws_s3_bucket.landing.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.landing.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.landing]
}


resource "aws_s3_object" "assets" {
  for_each = local.static_files

  bucket = aws_s3_bucket.landing.id
  key    = each.value
  source = "${local.site_root}/${each.value}"
  etag   = filemd5("${local.site_root}/${each.value}")
  content_type = lookup(
    local.mime_types,
    lower(element(split(".", each.value), length(split(".", each.value)) - 1)),
    "application/octet-stream"
  )
}
