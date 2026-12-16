
provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "aws-cicd-kubernetes-platform"
      Environment = "dev"
      ManagedBy   = "Terraform"
      Owner       = "DevOps-Portfolio"
    }
  }
}
