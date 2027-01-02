mock_provider "radarr" {}

mock_provider "sonarr" {}

mock_provider "vault" {}

run "every_root_folder_is_its_own_folder_under_data" {
  command = plan

  assert {
    condition = length(toset([
      for folder in [
        sonarr_root_folder.tv, sonarr_root_folder.tv_kids,
        radarr_root_folder.movies, radarr_root_folder.movies_kids, radarr_root_folder.movies_4k,
      ] : abspath(folder.path) if startswith(abspath(folder.path), "/data/")
    ])) == 5
    error_message = "Each library needs its own root folder below /data."
  }
}
