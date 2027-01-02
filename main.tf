# This root manages the root folders of Sonarr and Radarr.

provider "vault" {
  skip_child_token = true
}

# Terrakube supplies a short-lived OpenBao token from its workload identity.
# The addresses and keys exist only for this run and never enter plan or state.
ephemeral "vault_kv_secret_v2" "media" {
  mount = var.openbao_kv_mount
  name  = var.openbao_media_path
}

# The keys come from the entry of each app, the one place where a rotation renews them.
ephemeral "vault_kv_secret_v2" "app" {
  for_each = toset(["sonarr", "radarr"])

  mount = var.openbao_kv_mount
  name  = "${var.openbao_media_path}/${each.key}"
}

provider "sonarr" {
  url     = ephemeral.vault_kv_secret_v2.media.data["SONARR_URL"]
  api_key = ephemeral.vault_kv_secret_v2.app["sonarr"].data["SONARR_API_KEY"]
}

provider "radarr" {
  url     = ephemeral.vault_kv_secret_v2.media.data["RADARR_URL"]
  api_key = ephemeral.vault_kv_secret_v2.app["radarr"].data["RADARR_API_KEY"]
}

resource "sonarr_root_folder" "tv" {
  path = var.tv_root_folder
}

resource "sonarr_root_folder" "tv_kids" {
  path = var.tv_kids_root_folder
}

resource "radarr_root_folder" "movies" {
  path = var.movie_root_folder
}

resource "radarr_root_folder" "movies_kids" {
  path = var.movie_kids_root_folder
}

resource "radarr_root_folder" "movies_4k" {
  path = var.movie_4k_root_folder
}
