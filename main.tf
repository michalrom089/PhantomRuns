resource "aws_s3_bucket" "Example" {
    bucket = "my-unique-bucket-name-1234512341432"
}

resource "aws_s3_bucket" "Example2" {
    bucket = "my-unique-bucket-name-78954353980"
}

resource "aws_s3_bucket" "PRtoMainbucket" {
    bucket = "pr-to-main-bucket-test"
}
resource "aws_s3_bucket" "Example2" {
    bucket = "my-unique-bucket-name-78954353980"
}
