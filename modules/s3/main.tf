resource "aws_s3_bucket" "this" {
  tags = {
    Name = "${data.aws_caller_identity.current.account_id}-${data.aws_region.current.name}-s3-bucket"
  }
}
