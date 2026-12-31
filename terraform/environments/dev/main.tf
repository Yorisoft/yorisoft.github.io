terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = var.backend_bucket
    key    = var.backend_key
    region = var.backend_region
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "static_site" {
  source = "../../modules/static-site"
  bucket_name = format(
    "%s-%s-%s-an",
    var.bucket_name,
    data.aws_caller_identity.current.account_id,
    data.aws_region.current.region
  )
  s3_tags         = var.s3_tags
  custom_domain   = var.custom_domain
  s3_origin_id    = var.s3_origin_id
  cloudfront_tags = var.cloudfront_tags
  cloudfront_function_name = var.cloudfront_function_name
  cloudfront_function_code_path = var.cloudfront_function_code_path
  cloudfront_function_tags = var.cloudfront_function_tags
  oac_name = var.oac_name
  acm_tags = var.acm_tags
}
