resource "terraform_data" "table" {
  input = "${var.schema_name}.${var.name}"
}