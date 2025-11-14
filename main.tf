resource "random_id" "example_bucket_suffix" {
  byte_length = 8
}

resource "random_id" "example2_bucket_suffix" {
  byte_length = 8
}

resource "random_id" "pr_to_main_suffix" {
  byte_length = 8
}

output "example_bucket_suffix" {
  value = random_id.example_bucket_suffix.hex
}

output "example2_bucket_suffix" {
  value = random_id.example2_bucket_suffix.hex
}

output "pr_to_main_bucket_suffix" {
  value = random_id.pr_to_main_bucket_suffix.hex
}

