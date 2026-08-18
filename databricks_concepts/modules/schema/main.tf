resource "terraform_data" "schema" {
  input = "${var.catalog_name}.${var.name}"
}