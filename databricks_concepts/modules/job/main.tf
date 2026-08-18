resource "terraform_data" "job" {
  input = "${var.name} -> ${var.schema}"
}