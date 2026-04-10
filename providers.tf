provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project = "3-tier-architecture"
      Owner   = "Vansh"
      Env     = "Dev"
    }
  }
}