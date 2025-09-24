variable "location" {
  description = "Azure region"
  type        = string
  default     = "West Europe"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "devopsscenariogroup62727"
}

variable "acr_name" {
  description = "Name of the Azure Container Registry"
  type        = string
  default     = "devopsscenarioname62727"
}

variable "identity_name" {
  description = "Name of the user-assigned managed identity"
  type        = string
  default     = "devopsscenarioidentity62727"
}

variable "service_plan_name" {
  description = "Name of the App Service plan"
  type        = string
  default     = "devopsscenarioplan62727"
}

variable "web_app_name" {
  description = "Name of the Web App"
  type        = string
  default     = "devopsscenarioapp62727"
}

variable "java_image_name" {
  description = "Docker image name and tag for Java service"
  type        = string
  default     = "java-service:latest"
}

variable "python_image_name" {
  description = "Docker image name and tag for Python service"
  type        = string
  default     = "python-service:latest"
}

variable "web_app_port" {
  description = "Port on which the web app listens"
  type        = string
  default     = "8080"
}