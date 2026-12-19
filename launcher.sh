debug=0
if [[ ${1-} == --debug ]]; then
  debug=1
  shift
fi

if [[ $# -eq 0 || $1 == --help ]]; then
  printf 'Usage: petafab-directmesh [--debug] --probe | --launch | COMMAND [ARGS...]\n'
  printf 'Steam launch option: /absolute/path/to/petafab-directmesh %%command%%\n'
  exit 0
fi

if [[ $1 == --launch ]]; then
  steam_root="$HOME/.local/share/Steam"
  game_dir="$steam_root/steamapps/common/PETAFAB"
  export STEAM_COMPAT_CLIENT_INSTALL_PATH="$steam_root"
  export STEAM_COMPAT_DATA_PATH="$steam_root/steamapps/compatdata/5354780"
  export STEAM_COMPAT_INSTALL_PATH="$game_dir"
  export SteamAppId=5354780 SteamGameId=5354780
  cd "$game_dir"
  shift
  set -- steam-run "$steam_root/steamapps/common/SteamLinuxRuntime_4/_v2-entry-point" \
    --verb=waitforexitandrun -- "$steam_root/steamapps/common/Proton - Experimental/proton" \
    waitforexitandrun "$game_dir/petafab.exe" "$@"
fi

export VK_DRIVER_FILES="$PETAFAB_DIRECTMESH_ICD"
unset VK_ICD_FILENAMES

log_root="${XDG_STATE_HOME:-$HOME/.local/state}/petafab-directmesh"
mkdir -p "$log_root"
run_dir=$(mktemp -d "$log_root/$(date +%Y%m%d-%H%M%S)-XXXXXX")
ln -sfn "$run_dir" "$log_root/latest"
printf 'DirectMesh logs: %s\n' "$run_dir"
printf 'Vulkan driver: %s\n' "$VK_DRIVER_FILES" > "$run_dir/driver.txt"

if [[ $1 == --probe ]]; then
  vulkaninfo > "$run_dir/vulkaninfo.txt" 2> "$run_dir/vulkaninfo.stderr"
  grep -E 'deviceName|driverInfo|apiVersion|VK_EXT_mesh_shader|VK_EXT_descriptor_buffer|meshShader[[:space:]]*=|taskShader[[:space:]]*=' \
    "$run_dir/vulkaninfo.txt"
  printf '\nFull feature report: %s/vulkaninfo.txt\n' "$run_dir"
  for feature in meshShader taskShader descriptorBuffer; do
    if ! grep -Eq "${feature}[[:space:]]*=[[:space:]]*true" "$run_dir/vulkaninfo.txt"; then
      printf 'Required feature missing: %s\n' "$feature" >&2
      exit 1
    fi
  done
  exit 0
fi

export PROTON_LOG=1
export PROTON_LOG_DIR="$run_dir"
if [[ $debug == 1 ]]; then
  export PROTON_LOG=+msgbox
  export BC250_TRACE_COMPILE=1
else
  export WINEDEBUG=-all,+msgbox
fi
exec "$@" >> "$run_dir/driver.log" 2>&1
