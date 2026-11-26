terraform {
  backend "s3" {
    bucket = "save-tfstate-ec2"
    key = "dev/ec2.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
    # dynamodb_table = "ec2-encript"
  }
}