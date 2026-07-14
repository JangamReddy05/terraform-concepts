module "DEV" {
  source = "../../webappmahi"
  rg_name = "devrg_webapp"
  rg_location = "eastus2"
  os_type ="Linux"
  sku_name = "F1"
  app_name ="dev-app"
  asp_name =  "devaspt1"
}
