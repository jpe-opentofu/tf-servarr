# Servarr Configuration Workspace

The `tofu-proxmox-servarr-config` Terrakube workspace manages the root folders of Sonarr and Radarr
with the devopsarr providers. Terrakube logs in to OpenBao with its workload identity; ephemeral
reads supply the addresses and API keys of the applications.

The `servarr_wiring` role of the Ansible configuration repository owns the download clients,
so the state holds no client password.

## Installation

`TF_CLOUD_ORGANIZATION` and `TF_CLOUD_HOSTNAME` select the Terrakube server. Without them, start without the backend:

```bash
tofu init -backend=false
```

## Usage

```bash
tofu validate
tofu test
```

Credentialed plan, import, and apply operations run only in Terrakube.
