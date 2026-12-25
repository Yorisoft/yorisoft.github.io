# AWS hosting: aws.yorisoft.dev

A copy of my blog is also deplyed on AWS, served from a private S3 bucket through CloudFront. The main site stays on GitHub Pages.

![Architecture diagram](./aws.yorisoft.dev-architecture-diagram.svg)

## Flow of data & user request:

1. The user makes a request to `aws.yorisoft.dev`. My DNS provider (Gandi) points it to CloudFront.
2. The request is sent to CloudFront over HTTPS.
3. A CloudFront Function rewrites folder URLs, for example `/Projects/` to `/Projects/index.html`.
4. If the file isn't cached, CloudFront fetches it from an S3 bucket (us-east-1).
5. CloudFront returns the file to the user.

## AWS Services and why they exist

<img src="../public/icons/aws/s3.svg" height="36" /> 
- **Simple Storage Service (S3):** 
  - A cloud object storage service that lets users store and retrieve virtually any amount of data, like photos and backups, over the web on a pay-as-you-go basis.
  - A static site needs file storage, not a server so the project uses S3 to stores the built files from `dist/`. 

<img src="../public/icons/aws/cloudfront.svg" height="36" /> 
- **CloudFront:** 
  - A content delivery network (CDN). It speeds up the delivery of websites, APIs, video, and files by caching and routing traffic through edge locations closer to end users.
  -  Used to cache the website at endge locations worldwide. Provides HTTPS and keeps content close to visitors for fast delivery. 
<!-- - <img src="./public/icons/aws/cloudfront.svg" height="36" /> **Origin Access Control**: -->
<!--   - Signs CloudFront's requests to S3 -->
<!--   - Lets the bucket stay private -->

<img src="../public/icons/aws/cloudfront-functions.svg" height="36" /> 
- **CloudFront Function:** 
  - A CloudFront feature that lets users run lightweight JavaScript code directly at AWS edge locations to modify requests, responses, and connections with submillisecond startup times.
  - Adds `index.html` to folder URLs. A private S3 bucket doesn't do this itself.

<img src="../public/icons/aws/acm.svg" height="36" /> 
- **AWS Cerficate Manager (ACM):** 
  - A service that creates, stores, renews, imports, and exports SSL/TLS X.509 certificates to encrypt traffic in transit across public websites and internal networks.
  - Used to obtain a TLS certificate for `aws.yorisoft.dev`. CloudFront requires its certificates in this region.
  
<img src="../public/icons/aws/budgets.svg" height="36" /> 
- **Budgets:** 
  - A suite of tools and features AWS provides to pay invoices, track usage, forecast spend, and optimize cloud costs
  - Used to create a Budget - a custom cost tracking rule and threshold that monitors AWS spending, and send email alerts.

## Key settings

- **Bucket:** All public access blocked, ACLs disabled, and static website hosting off.
- **CloudFront:** pay-as-you-go, HTTP redirects to HTTPS, GET and HEAD only, and CachingOptimized.
- **Errors:** Both 403 and 404 return `/404.html` with status 404. A private bucket answers 403 for missing files.

## Deploying an update (manual)

1. `npm ci`
2. `npm run build -- --site https://aws.yorisoft.dev`
3. Upload the **contents** of `dist/` to the bucket.
4. In CloudFront, create an invalidation for `/*`.

Uploading does not remove old files. Delete any that the site no longer uses.

## Teardown

1. Delete the `aws` CNAME in Gandi.
2. Disable the CloudFront distribution, wait, then delete it.
3. Delete the CloudFront Function and Origin Access Control.
4. Empty the S3 bucket, then delete it.
5. Delete the ACM certificate, then its validation CNAME.

## Next steps

- [ ] Describe the infrastructure in Terraform
- [ ] Deploy from GitHub Actions using OIDC
