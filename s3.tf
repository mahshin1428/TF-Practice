resource "aws_s3_bucket" "test-by-mahshin" {
  bucket = "devops-test-mahshin"
  tags = {
    Name = "devops-test"
  }
}