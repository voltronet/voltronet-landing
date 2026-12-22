terraform {
  backend "s3" {
    bucket                      = "voltronet-tfstate-local"
    key                         = "voltronet-landing/terraform.tfstate"
    region                      = "us-east-1"
    encrypt                     = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    force_path_style            = true
  }
}
