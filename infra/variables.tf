variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "floci_endpoint" {
  type    = string
  default = "http://localhost:9878"
}

variable "bucket_name" {
  type    = string
  default = "voltronet-landing-local"
}
