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

variable "oac_name" {
  description = "Name of Origin Access Control attached to Cloudfront for S3 access"
  type = string
  default = "default-oac"
}

variable "cloudfront_function_name" {
  description = "Name of cloudfront function"
  type = string
  default = "add-index-html"
}

variable "cloudfront_function_code_path" {
  description = "Path of cloudfront function code"
  type = string
  default = "add_index.js"
}

variable "cloudfront_function_tags" {
  description = "A map of tags to assign to AWS Cloudfront function resource"
  type = map(string)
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

variable "backend_bucket" {
  description = "Name of S3 bucket for storing .tfstate files (Terraform backend)"
  type = string
  default = "tfstate-449689169142-us-east-1-an"
}

variable "backend_key" {
  description = "Path to .tfstate file stored inside of S3 bucket (Terraform backend)"
  type = string
  default = "blog/terraform.tfstate"
}

variable "backend_region" {
  description = "Region of S3 bucket (Terraform backend)"
  type = string
  default = "us-east-1"
}
