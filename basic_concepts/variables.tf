variable "message" {
  type    = string
  default = "first variable"
}

variable "environments" {
  type = set(string)

  default = [
    "development",
    "staging",
    "production"
    ]
}

variable "schemas" {
  type = set(string)

  default = [
    "bronze",
    "silver",
    "gold"
  ]
}