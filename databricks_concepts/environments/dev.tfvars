environment  = "dev"
catalog_name = "analytics"

schemas = [
  "bronze",
  "silver",
  "gold"
]

job_name = "daily-sales-v2"

tables = {
  bronze = [
    "raw_sales"
  ]

  silver = [
    "sales"
  ]

  gold = [
    "daily_sales"
  ]
}