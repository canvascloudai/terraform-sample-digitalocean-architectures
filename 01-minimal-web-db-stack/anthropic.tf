# Anthropic Claude Platform resources for a Cloud World Model GitHub App test.
# organization_id is a placeholder UUID from the provider docs. No API keys or
# other secrets are set here; the provider would read ANTHROPIC_API_KEY or an
# `ant` CLI profile only if this were applied.

variable "anthropic_organization_id" {
  type        = string
  description = "Anthropic organization UUID from the Claude Console or `ant auth status`."
  default     = "00000000-0000-0000-0000-000000000000"
}

provider "anthropic" {
  organization_id = var.anthropic_organization_id
}

resource "anthropic_workspace" "platform" {
  name          = "cwm-test-platform"
  display_color = "#6C5BB9"
  tags = {
    env  = "test"
    team = "platform"
  }
}

resource "anthropic_beta_environment" "sandbox" {
  name        = "cwm-test-sandbox"
  description = "Cloud sandbox for the Cloud World Model test agent."

  config = {
    cloud = {
      networking = {
        limited = {
          allow_package_managers = true
        }
      }
    }
  }
}

resource "anthropic_beta_agent" "assistant" {
  name        = "cwm-test-assistant"
  description = "General-purpose assistant with the built-in toolset."

  model = {
    id = "claude-opus-5"
  }

  system = "You are a concise, careful assistant. Prefer small, verifiable steps."

  tools = [
    {
      agent_toolset_20260401 = {
        configs = [
          { web_search = { enabled = false } },
          { web_fetch = { enabled = false } },
        ]
      }
    },
  ]
}

resource "anthropic_beta_vault" "test" {
  display_name = "cwm-test-vault"
  metadata = {
    environment = "test"
  }
}
