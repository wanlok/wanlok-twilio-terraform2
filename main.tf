terraform {
  required_providers {
    twilio = {
      source  = "twilio/twilio"
      version = ">= 0.4.0"
    }
  }
}

provider "twilio" {
  username = var.twilio_account_sid
  password = var.twilio_auth_token
}

variable "twilio_account_sid"   { type = string }
variable "twilio_auth_token"    { type = string }
variable "twilio_verify_sid"    { type = string }
variable "twilio_function_name" { type = string }
variable "auth0_secret"         { type = string }

resource "twilio_serverless_services_v1" "main" {
  friendly_name = var.twilio_function_name
  unique_name   = var.twilio_function_name
}

resource "twilio_serverless_services_functions_v1" "auth0_log_stream" {
  service_sid   = twilio_serverless_services_v1.main.sid
  friendly_name = "auth0_log_stream"
}

resource "twilio_serverless_services_functions_v1" "hello_world" {
  service_sid   = twilio_serverless_services_v1.main.sid
  friendly_name = "hello_world"
}

resource "twilio_serverless_services_environments_v1" "dev" {
  service_sid = twilio_serverless_services_v1.main.sid
  unique_name = "dev"
}

resource "twilio_serverless_services_environments_variables_v1" "account_sid" {
  service_sid     = twilio_serverless_services_v1.main.sid
  environment_sid = twilio_serverless_services_environments_v1.dev.sid
  key             = "ACCOUNT_SID"
  value           = var.twilio_account_sid
}

resource "twilio_serverless_services_environments_variables_v1" "auth_token" {
  service_sid     = twilio_serverless_services_v1.main.sid
  environment_sid = twilio_serverless_services_environments_v1.dev.sid
  key             = "AUTH_TOKEN"
  value           = var.twilio_auth_token
}

resource "twilio_serverless_services_environments_variables_v1" "twilio_verify_sid" {
  service_sid     = twilio_serverless_services_v1.main.sid
  environment_sid = twilio_serverless_services_environments_v1.dev.sid
  key             = "TWILIO_VERIFY_SID"
  value           = var.twilio_verify_sid
}

resource "twilio_serverless_services_environments_variables_v1" "auth0_secret" {
  service_sid     = twilio_serverless_services_v1.main.sid
  environment_sid = twilio_serverless_services_environments_v1.dev.sid
  key             = "AUTH0_SECRET"
  value           = var.auth0_secret
}

resource "twilio_serverless_services_environments_variables_v1" "twilio_function_name" {
  service_sid     = twilio_serverless_services_v1.main.sid
  environment_sid = twilio_serverless_services_environments_v1.dev.sid
  key             = "twilio_function_name"
  value           = var.twilio_function_name
}

output "service_sid" {
  value = twilio_serverless_services_v1.main.sid
}

output "environment_sid" {
  value = twilio_serverless_services_environments_v1.dev.sid
}

output "auth0_log_stream_function_sid" {
  value = twilio_serverless_services_functions_v1.auth0_log_stream.sid
}

output "hello_world_function_sid" {
  value = twilio_serverless_services_functions_v1.hello_world.sid
}
