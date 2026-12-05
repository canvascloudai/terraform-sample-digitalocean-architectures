terraform {
  required_providers {
    digitalocean = {
      source = "digitalocean/digitalocean"
    }
    anthropic = {
      source  = "anthropics/anthropic"
      version = "~> 0.1.0"
    }
  }
}
