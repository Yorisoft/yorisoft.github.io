output "site_bucket_name" {
  value = aws_s3_bucket.site_bucket.id
}

output "site_bucket_domain_name" {
  value = aws_s3_bucket.site_bucket.bucket_domain_name
}

output "site_bucket_arn" {
  value = aws_s3_bucket.site_bucket.arn
}

output "site_bucket_region" {
  value = aws_s3_bucket.site_bucket.bucket_region
}

output "blog_distribution_id" {
  value = aws_cloudfront_distribution.blog_distribution.id
}

output "blog_distribution_domain_name" {
  value = aws_cloudfront_distribution.blog_distribution.domain_name
}

output "blog_distribution_arn" {
  value = aws_cloudfront_distribution.blog_distribution.arn
}

output "blog_distribution_status" {
  value = aws_cloudfront_distribution.blog_distribution.status
}

output "cloudfront_add_index_function_arn" {
  value = aws_cloudfront_function.add_index_function.arn
}

output "cloudfront_add_index_function_status" {
  value = aws_cloudfront_function.add_index_function.status
}

output "acm_cert_domain_name" {
  value = aws_acm_certificate.acm_cert.domain_name
}

output "acm_cert_domain_validation_options" {
  value = aws_acm_certificate.acm_cert.domain_validation_options
}

output "acm_cert_status" {
  value = aws_acm_certificate.acm_cert.status
}

output "acm_cert_type" {
  value = aws_acm_certificate.acm_cert.type
}

