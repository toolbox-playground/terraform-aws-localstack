provider "aws" {
  region                      = "sa-east-1"
  access_key                  = "teste"
  secret_key                  = "teste"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2        = "http://localhost:4566"
    ecs        = "http://localhost:4566"
    eks        = "http://localhost:4566"
    iam        = "http://localhost:4566"
    rds        = "http://localhost:4566"
    cloudfront = "http://localhost:4566"
    s3         = "http://localhost:4566"
    elb        = "http://localhost:4566"
    elbv2      = "http://localhost:4566"
    autoscaling = "http://localhost:4566"
  }
}
