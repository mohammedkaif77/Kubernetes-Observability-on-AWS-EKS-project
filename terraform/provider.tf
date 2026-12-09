provider "aws" {
  region  = "ap-south-2"
  profile = "observability"

  default_tags {
    tags = {
      Project     = "Kubernetes-Observability"
      Environment = "Learning"
      ManagedBy   = "Terraform"
    }
  }
}