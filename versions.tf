terraform {
  required_version = ">= 1.11"

  # Organization and hostname come from TF_CLOUD_ORGANIZATION and TF_CLOUD_HOSTNAME.
  cloud {
    workspaces {
      name = "tofu-proxmox-servarr-config"
    }
  }

  required_providers {
    sonarr = {
      source  = "devopsarr/sonarr"
      version = "~> 3.4"
    }
    radarr = {
      source  = "devopsarr/radarr"
      version = "~> 2.3"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "5.14.0"
    }
  }
}
