# S3 Bucket
resource "aws_s3_bucket" "site_bucket" {
  bucket           = var.bucket_name
  bucket_namespace = "account-regional"

  tags = var.s3_tags
}

resource "aws_s3_bucket_public_access_block" "site_bucket_public_access" {
  bucket = aws_s3_bucket.site_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "site_bucket_ownership_controls" {
  bucket = aws_s3_bucket.site_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "site_bucket_server_side_encryption" {
  bucket = aws_s3_bucket.site_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "AES256"
    }
  }
}

resource "aws_s3_bucket_policy" "site_bucket_cloudfront_access_policy" {
  bucket = aws_s3_bucket.site_bucket.id
  policy = data.aws_iam_policy_document.cloudfront_origin_bucket_policy.json
}

# Cloudfront
# See https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-s3.html
data "aws_iam_policy_document" "cloudfront_origin_bucket_policy" {
  policy_id = "PolicyForCloudFrontPrivateContent"

  statement {
    sid    = "AllowCloudFrontServicePrincipal"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = [
      "s3:GetObject",
    ]

    resources = [
      "${aws_s3_bucket.site_bucket.arn}/*",
    ]

    condition {
      test     = "ArnLike"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.blog_distribution.arn]
    }
  }
}

resource "aws_cloudfront_origin_access_control" "origin_access_control" {
  name                              = "default-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

data "aws_cloudfront_cache_policy" "cache_policy" {
  name = "Managed-CachingOptimized"
}

resource "aws_cloudfront_distribution" "blog_distribution" {
  origin {
    domain_name              = aws_s3_bucket.site_bucket.bucket_regional_domain_name
    origin_access_control_id = aws_cloudfront_origin_access_control.origin_access_control.id
    origin_id                = var.s3_origin_id
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "Cloudfront distrabution for static website"
  default_root_object = "index.html"

  aliases = [var.custom_domain]

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = var.s3_origin_id
    cache_policy_id = data.aws_cloudfront_cache_policy.cache_policy.id
    viewer_protocol_policy = "redirect-to-https"
    compress = true

    function_association {
      event_type   = "viewer-request"
      function_arn = aws_cloudfront_function.add_index_function.arn
    }
  }

  price_class = "PriceClass_All"

  restrictions {
    geo_restriction {
      restriction_type = "none"
      locations        = []
    }
  }

  tags = var.cloudfront_tags

  viewer_certificate {
    acm_certificate_arn = aws_acm_certificate_validation.cert_validation.certificate_arn
    ssl_support_method  = "sni-only"
  }

  custom_error_response {
    error_code = 403
    response_code = 404
    response_page_path = "/404.html"
    error_caching_min_ttl = 10
  }
  custom_error_response {
    error_code = 404
    response_code = 404
    response_page_path = "/404.html"
    error_caching_min_ttl = 10
  }
}

resource "aws_cloudfront_function" "add_index_function" {
  name    = "add-index-html"
  runtime = "cloudfront-js-2.0"
  publish = true
  code    = file("${path.module}/add_index.js")
}

resource "aws_acm_certificate" "acm_cert" {
  domain_name       = var.custom_domain
  validation_method = "DNS"

  tags = var.acm_tags

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "cert_validation" {
  certificate_arn         = aws_acm_certificate.acm_cert.arn
}

