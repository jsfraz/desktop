# This script is meant to be sourced.
# It's not for directly running.
printf "${STY_CYAN}[$0]: 3. Linking config files\n${STY_RST}"

# shellcheck shell=bash

# Config files are symlinks into this repo; a worktree can be removed and break them.
if [[ -f "$REPO_ROOT/.git" ]]; then
  printf "${STY_YELLOW}[$0]: Warning: running from a git worktree. Config symlinks point into \"$REPO_ROOT\"; removing this worktree breaks them. Run ./setup install-files from the main checkout instead.${STY_RST}\n"
fi

function warning_overwrite(){
  printf "${STY_YELLOW}"
  printf "The command below overwrites the destination.\n"
  printf "${STY_RST}"
}
function auto_backup_configs(){
  local backup=false
  case $ask in
    false) if [[ ! -d "$BACKUP_DIR" ]]; then local backup=true;fi;;
    *)
      printf "${STY_RED}"
      printf "Would you like to backup clashing dirs/files to \"$BACKUP_DIR\"?\n"
      printf "${STY_RST}"
      while true;do
        echo "  y = Yes, backup"
        echo "  n/s = No, skip to next"
        local p; read -p "====> " p
        case $p in
          [yY]) echo -e "${STY_BLUE}OK, doing backup...${STY_RST}"
            local backup=true;break ;;
          [nNsS]) echo -e "${STY_BLUE}Alright, skipping...${STY_RST}"
            local backup=false;break ;;
          *) echo -e "${STY_RED}Please enter [y/n/s].${STY_RST}";;
        esac
      done
      ;;
  esac
  if $backup;then
    backup_clashing_targets dots/.config $XDG_CONFIG_HOME "${BACKUP_DIR}/.config"
    backup_clashing_targets dots/.local/share $XDG_DATA_HOME "${BACKUP_DIR}/.local/share"
    printf "${STY_BLUE}Backup into \"${BACKUP_DIR}\" finished.${STY_RST}\n"
  fi
}
function gen_firstrun(){
  x mkdir -p "$(dirname ${FIRSTRUN_FILE})"
  x touch "${FIRSTRUN_FILE}"
  x mkdir -p "$(dirname ${INSTALLED_LISTFILE})"
  realpath -se "${FIRSTRUN_FILE}" >> "${INSTALLED_LISTFILE}"
}
cp_file(){
  # NOTE: This function is only for using in other functions
  x mkdir -p "$(dirname $2)"
  x cp -f "$1" "$2"
  x mkdir -p "$(dirname ${INSTALLED_LISTFILE})"
  realpath -se "$2" >> "${INSTALLED_LISTFILE}"
}
rsync_dir(){
  # NOTE: This function is only for using in other functions
  x mkdir -p "$2"
  local dest="$(realpath -se $2)"
  x mkdir -p "$(dirname ${INSTALLED_LISTFILE})"
  rsync -a --out-format='%i %n' "$1"/ "$2"/ | awk -v d="$dest" '$1 ~ /^>/{ sub(/^[^ ]+ /,""); printf d "/" $0 "\n" }' >> "${INSTALLED_LISTFILE}"
}
# Files written by apps or theming at runtime. Symlinking them would make every
# wallpaper/theme change a git modification, so they stay real copies.
LINK_COPY_KEEP=(
  "dots/.config/hypr/hyprland/colors.lua"
  "dots/.config/hypr/hyprlock/colors.conf"
  "dots/.config/fuzzel/fuzzel_theme.ini"
  "dots/.config/fish/fish_variables"
)
# Overwritten on each run like before, but apps rewrite it too -> copy.
LINK_COPY_OVERWRITE=("dots/.config/kdeglobals")

link_is_listed(){
  local needle="$1"; shift
  local i
  for i in "$@"; do [[ "$i" == "$needle" ]] && return 0; done
  return 1
}
link_one(){
  # NOTE: This function is only for using in other functions
  local s; s="$(realpath -e "$1")"
  local t="$2"
  if [[ -L "$t" && "$(readlink -f "$t")" == "$s" ]]; then return 0; fi
  if [[ -e "$t" || -L "$t" ]]; then
    x rm -rf -- "$t"
  fi
  x mkdir -p "$(dirname "$t")"
  x ln -s -- "$s" "$t"
  x mkdir -p "$(dirname ${INSTALLED_LISTFILE})"
  realpath -se "$t" >> "${INSTALLED_LISTFILE}"
}
link_copy_once(){
  # Copy only when missing, so runtime state is not reset by a reinstall.
  # NOTE: This function is only for using in other functions
  [[ -e "$2" ]] && return 0
  v cp_file "$1" "$2"
}
prune_dead_links(){
  # NOTE: This function is only for using in other functions
  local dir="$1" l dest
  [[ -d "$dir" ]] || return 0
  while IFS= read -r -d '' l; do
    dest="$(readlink -- "$l")"
    [[ "$dest" == "$REPO_ROOT"/* ]] || continue
    [[ -e "$dest" ]] && continue
    echo -e "${STY_YELLOW}[$0]: Removing dead symlink \"$l\"${STY_RST}"
    x rm -f -- "$l"
  done < <(find "$dir" -xtype l -print0)
}
link_dir(){
  # NOTE: This function is only for using in other functions
  local s="$1" t="$2" src rel dst
  x mkdir -p "$t"
  while IFS= read -r -d '' src; do
    rel="${src#"$s"/}"
    dst="$t/$rel"
    if [[ -d "$src" ]]; then
      x mkdir -p "$dst"
    elif link_is_listed "$src" "${LINK_COPY_KEEP[@]}"; then
      link_copy_once "$src" "$dst"
    elif link_is_listed "$src" "${LINK_COPY_OVERWRITE[@]}"; then
      v cp_file "$src" "$dst"
    else
      link_one "$src" "$dst"
    fi
  done < <(find "$s" -mindepth 1 \( -name .git -prune \) -o -print0)
  prune_dead_links "$t"
}
function install_file(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  v link_one "$1" "$2"
}
function install_file__auto_backup(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  # Pre-existing configs are copied to $BACKUP_DIR by auto_backup_configs.
  install_file "$@"
}
function install_dir(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  v link_dir "$1" "$2"
}
function install_dir__sync(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  install_dir "$@"
}
function install_dir__skip_ifexist(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  if [ -d "$2" ];then
    echo -e "${STY_BLUE}[$0]: \"$2\" already exists, will not do anything.${STY_RST}"
  else
    echo -e "${STY_YELLOW}[$0]: \"$2\" does not exist yet.${STY_RST}"
    install_dir "$@"
  fi
}
function install_dir__ignore_existing(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  # Links files that exist in the repo, leaves any extra local files alone.
  install_dir "$@"
}
function install_dir__sync_exclude(){
  # NOTE: Do not add prefix `v` or `x` when using this function
  # Nothing is deleted anymore, so exclude patterns are not needed.
  install_dir "$1" "$2"
}
function install_google_sans_flex(){
  local font_name="Google Sans Flex"
  local src_name="google-sans-flex"
  local src_url="https://github.com/end-4/google-sans-flex"
  local src_dir="$REPO_ROOT/cache/$src_name"
  local target_dir="${XDG_DATA_HOME}/fonts/illogical-impulse-$src_name"
  if fc-list | grep -qi "$font_name"; then return; fi
  x mkdir -p $src_dir
  x cd $src_dir
  try git init -b main
  try git remote add origin $src_url
  x git pull origin main 
  x git submodule update --init --recursive
  warning_overwrite
  rsync_dir "$src_dir" "$target_dir" 
  x fc-cache -fv
  x cd $REPO_ROOT
  x mkdir -p "$(dirname ${INSTALLED_LISTFILE})"
  realpath -se "$target_dir" >> "${INSTALLED_LISTFILE}"
}

# openSUSE: repo-tracked files carry the SUSE values directly (see dots/), so only
# files that stay copies need patching here.
function patch_suse_configs(){
  local f="${XDG_CONFIG_HOME}/illogical-impulse/config.json"
  if [ -f "$f" ]; then
    sed -i 's|pkexec pacman -Syu|pkexec zypper dup|g' "$f"
  fi
  f="${XDG_CONFIG_HOME}/kdeglobals"
  if [ -f "$f" ]; then
    sed -i 's|^widgetStyle=Darkly$|widgetStyle=Breeze|' "$f"
  fi
}

#####################################################################################
# In case some dirs does not exists
for i in "$XDG_BIN_HOME" "$XDG_CACHE_HOME" "$XDG_CONFIG_HOME" "$XDG_DATA_HOME"; do
  if ! test -e "$i"; then
    v mkdir -p "$i"
  fi
done
case "${INSTALL_FIRSTRUN}" in
  # When specify --firstrun
  true) sleep 0 ;;
  # When not specify --firstrun
  *)
    if test -f "${FIRSTRUN_FILE}"; then
      INSTALL_FIRSTRUN=false
    else
      INSTALL_FIRSTRUN=true
    fi
    ;;
esac


showfun auto_update_git_submodule
v auto_update_git_submodule

# Backup
if [[ ! "${SKIP_BACKUP}" == true ]]; then auto_backup_configs; fi

case "${EXPERIMENTAL_FILES_SCRIPT}" in
  true)source sdata/subcmd-install/3.files-exp.sh;;
  *)source sdata/subcmd-install/3.files-legacy.sh;;
esac

if [[ "$OS_GROUP_ID" == "suse" ]]; then
  showfun patch_suse_configs
  v patch_suse_configs
fi

if [[ ! "$OS_GROUP_ID" == "fedora" ]]; then
  showfun install_google_sans_flex
  v install_google_sans_flex
fi

#####################################################################################

v gen_firstrun
v dedup_and_sort_listfile "${INSTALLED_LISTFILE}" "${INSTALLED_LISTFILE}"

# Prevent hyprland from not fully loaded
sleep 1
try hyprctl reload

#####################################################################################
printf "\n"
printf "\n"
printf "\n"
printf "${STY_CYAN}[$0]: Finished${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}When starting Hyprland from your display manager (login screen) ${STY_RED} DO NOT SELECT UWSM ${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}If you are already running Hyprland,${STY_RST}\n"
printf "${STY_CYAN}Press ${STY_INVERT} Ctrl+Super+T ${STY_RST}${STY_CYAN} to select a wallpaper${STY_RST}\n"
printf "${STY_CYAN}Press ${STY_INVERT} Super+/ ${STY_RST}${STY_CYAN} for a list of keybinds${STY_RST}\n"
printf "\n"
printf "${STY_CYAN}For suggestions/hints after installation:${STY_RST}\n"
printf "${STY_CYAN}${STY_UNDERLINE} https://ii.clsty.link/en/ii-qs/01setup/#post-installation ${STY_RST}\n"
printf "\n"

if [[ -z "${ILLOGICAL_IMPULSE_VIRTUAL_ENV}" ]]; then
  printf "\n${STY_RED}[$0]: \!! Important \!! : Please ensure environment variable ${STY_RST} \$ILLOGICAL_IMPULSE_VIRTUAL_ENV ${STY_RED} is set to proper value (by default \"~/.local/state/quickshell/.venv\"), or Quickshell config will not work. We have already provided this configuration in ~/.config/hypr/hyprland/env.conf, but you need to ensure it is included in hyprland.conf, and also a restart is needed for applying it.${STY_RST}\n"
fi
