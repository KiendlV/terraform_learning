module "catalog" {
  source = "./modules/catalog"

  name = "${local.prefix}-${var.catalog_name}"
}

module "schema" {
  for_each = var.schemas

  source = "./modules/schema"

  catalog_name = module.catalog.name
  name         = each.key
}

module "job" {
  source = "./modules/job"

  name   = "${local.prefix}-${var.job_name}"
  schema = module.schema["silver"].name
}

module "table" {
  for_each = {
    for table in flatten([
      for schema_name, table_names in var.tables : [
        for table_name in table_names : {
          key         = "${schema_name}.${table_name}"
          schema_name = schema_name
          table_name  = table_name
        }
      ]
    ]) : table.key => table
  }

  source = "./modules/table"

  schema_name = module.schema[each.value.schema_name].name
  name        = each.value.table_name
}