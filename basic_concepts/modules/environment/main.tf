resource "terraform_data" "environment" {
  input = "${var.project}-${var.environment}"
}