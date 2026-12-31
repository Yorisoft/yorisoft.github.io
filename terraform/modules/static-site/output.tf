output "bucket_name" {
  value = aws_s3_bucket.bucket.id
}

output "bucket_domain_name" {
  value = aws_s3_bucket.bucket.bucket_domain_name
}

output "bucket_arn" {
  value = aws_s3_bucket.bucket.arn
}

output "bucket_region" {
  value = aws_s3_bucket.bucket.bucket_region
}

output "distribution_id" {
  value = aws_cloudfront_distribution.distribution.id
}

output "distribution_domain_name" {
  value = aws_cloudfront_distribution.distribution.domain_name
}

output "distribution_arn" {
  value = aws_cloudfront_distribution.distribution.arn
}

output "distribution_status" {
  value = aws_cloudfront_distribution.distribution.status
}

output "cloudfront_function_arn" {
  value = aws_cloudfront_function.cf_function.arn
}

output "cloudfront_function_status" {
  value = aws_cloudfront_function.cf_function.status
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

