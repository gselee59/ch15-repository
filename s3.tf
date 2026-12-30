# 10. S3 생성 [ 콘솔에서 생성하는것이 아닌 코드로 생성하기 ]
resource "aws_s3_bucket" "ldcc-as-demo" {
  bucket = "ch15-demo-gselee59-208850415903"
}