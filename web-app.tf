




## Reasoning for using version 3 of app service environment: 
# There are no networking dependencies on the customer's virtual network. 
# You can secure all inbound and outbound traffic and route outbound traffic as you want.
# App service environment name MUST be unique globally

resource "azurerm_app_service_environment_v3" "app_env1" {
  name = "AppEnvironment55566566"
  resource_group_name = azurerm_resource_group.rg.name
  subnet_id = azurerm_subnet.subnet1.id
  internal_load_balancing_mode = "Web, Publishing"

cluster_setting {
    name  = "DisableTls1.0"
    value = "1"
  }

  cluster_setting {
    name  = "InternalEncryption"
    value = "true"
  }

  cluster_setting {
    name  = "FrontEndSSLCipherSuiteOrder"
    value = "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"
  }


}

#change region to India South, UK South, Australia, US Central for service plan to work
resource "azurerm_service_plan" "service_plan" {
  name = "Service_plan6666686"
  resource_group_name = azurerm_resource_group.rg.name
  location = var.location
  per_site_scaling_enabled = true

  
  app_service_environment_id = azurerm_app_service_environment_v3.app_env1.id

  sku_name = "I3v2"
  os_type = "Linux"
}

resource "azurerm_linux_web_app" "Linux_web_app" {
  name = "Linux-web-app"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name

  service_plan_id = azurerm_service_plan.service_plan.id

    site_config {
      application_stack {
        // docker_image_name = "docker/welcome-to-docker"
       // docker_registry_url = azurerm_container_group.Container_group.container[0].image

        docker_registry_url = "https://hub.docker.com/r/docker/welcome-to-docker"
        docker_image_name = "welcome-to-docker"


        
      }

    }
}