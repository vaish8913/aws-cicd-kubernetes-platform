
terraform {
  backend "s3" {
    bucket       = "aws-cicd-kubernetes-platform-tfstate-794038218083-ap-south-1"
    key          = "aws-cicd-kubernetes-platform/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
