variable "custom_domain" {
  description = "Custom domain name"
  type = string
}

variable "bucket_name" {
  description = "Name of S3 bucket containing static site files"
  type        = string
}

variable "s3_tags" {
  description = "A map of tags to assign to AWS S3 resource"
  type        = map(string)
}

variable "s3_origin_id" {
  description = "Nickname for a cloudfront origin/source"
  type = string
}

variable "cloudfront_tags" {
  description = "A map of tags to assign to AWS Cloudfront resource"
  type = map(string)
}

variable "oac_name" {
  description = "Name of Origin Access Control attached to Cloudfront for S3 access"
  type = string
}

variable "cloudfront_function_name" {
  description = "Name of cloudfront function"
  type = string
}

variable "cloudfront_function_code_path" {
  description = "Path of cloudfront function code"
  type = string
}

variable "cloudfront_function_tags" {
  description = "A map of tags to assign to AWS Cloudfront function resource"
  type = map(string)
}

variable "acm_tags" {
  description = "A map of tags to assign to AWS ACM resource"
  type = map(string)
}
