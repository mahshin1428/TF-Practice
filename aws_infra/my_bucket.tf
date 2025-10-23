resource "aws_s3_bucket" "test-by-mahshin" {
  bucket = "${var.my-env}-devops-test-mahshin"
  tags = {
    Name = "${var.my-env}-devops-test"
    enviroment = var.my-env
  }
}