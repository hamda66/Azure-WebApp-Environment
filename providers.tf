terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
        //version = "4.0.1"
        version = "3.117.1"
    }

  }
}


provider "azurerm" {
  # Configuration options

  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
    
  }
  
}
