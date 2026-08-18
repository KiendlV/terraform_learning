variable "environment" {
  type = string
}

variable "catalog_name" {
  type = string
}

variable "schemas" {
  type = set(string)
}

variable "job_name" {
  type = string
}

variable "tables" {
  type = map(set(string))
}