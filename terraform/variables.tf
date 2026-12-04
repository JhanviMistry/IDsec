variable "auth0_domain" {
  type        = string
  description = "Auth0 tenant domain (e.g., zt-sandbox-demo.us.auth0.com)"
}

variable "auth0_client_id" {
  type        = string
  description = "Auth0 M2M Application Client ID for Terraform"
}

variable "auth0_client_secret" {
  type        = string
  sensitive   = true
  description = "Auth0 M2M Application Client Secret for Terraform"
}

variable "app_base_urls" {
  type        = list(string)
  description = "Allowed callback and logout base URLs for local dev and deployed host"
  default = [
    "http://localhost:8000",
    "https://your-app.onrender.com"
  ]
}

variable "demo_user_password" {
  type        = string
  sensitive   = true
  description = "Password for the demo user account"
}