variable "custom_domain" {
  description = "Custom domain name"
  type        = string
  default     = "aws-dev.yorisoft.dev"
}

variable "bucket_name" {
  description = "Name of S3 bucket containing static site files"
  type        = string
  default     = "yorisoft-blog"
}

variable "s3_tags" {
  description = "A map of tags to assign to AWS S3 resource"
  type        = map(string)
  default = {
    Name        = "yorisoft-blog"
    Environment = "dev"
  }
}

variable "s3_origin_id" {
  description = "Nickname for a cloudfront origin/source"
  type        = string
  default     = "s3_bucket"
}

variable "cloudfront_tags" {
  description = "A map of tags to assign to AWS Cloudfront resource"
  type        = map(string)
  default = {
    Name        = "yorisoft-blog"
    Environment = "dev"
  }
}

variable "acm_tags" {
  description = "A map of tags to assign to AWS ACM resource"
  type = map(string)
  default = {
    Name        = "yorisoft-blog"
    Environment = "dev"
  }
}
