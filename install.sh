#!/usr/bin/env bash

# Maintainer: Christian Kühn (damachin3 at proton dot me)
# website: https://github.com/damachine/tkginstaller

set -euo pipefail

readonly _pkgname="tkginstaller"
readonly _target="/usr/bin/${_pkgname}"
readonly _bash_completion_target="/usr/share/bash-completion/completions/${_pkgname}.bash"
readonly _zsh_completion_target="/usr/share/zsh/site-functions/_${_pkgname}"
readonly _source_base="https://raw.githubusercontent.com/damachine/tkginstaller/refs/heads/master"
declare -a _tmpfiles=()
_resolved_source=""

msg_info() {
  printf '==> %s\n' "$*"
}

msg_error() {
  printf 'ERROR: %s\n' "$*" >&2
}

usage() {
  cat <<'EOF'
Usage: ./install.sh [OPTIONS]

Options:
  -u, --uninstall   Remove the script and shell completions
  -h, --help        Show this help

Examples:
  sudo ./install.sh
  sudo ./install.sh --uninstall
EOF
}

cleanup() {
  ((${#_tmpfiles[@]} == 0)) || rm -f -- "${_tmpfiles[@]}"
}

_resolve_source() {
  local _srcdir="$1"
  local _relative_path="$2"

  if [[ -n "${_srcdir}" && -f "${_srcdir}/${_relative_path}" ]]; then
    _resolved_source="${_srcdir}/${_relative_path}"
    return
  fi

  command -v curl >/dev/null 2>&1 || {
    msg_error "Local source missing and curl is required for download fallback"
    return 1
  }

  _resolved_source="$(mktemp)"
  _tmpfiles+=("${_resolved_source}")
  msg_info "Downloading ${_relative_path}"
  curl --connect-timeout 10 --max-time 60 -fsSL "${_source_base}/${_relative_path}" -o "${_resolved_source}"
}

_check_targets() {
  local _file _owner
  for _file in "${_target}" "${_bash_completion_target}" "${_zsh_completion_target}"; do
    if [[ -d "${_file}" && ! -L "${_file}" ]]; then
      msg_error "Installation path is a directory: ${_file}"
      return 1
    fi
    if command -v pacman >/dev/null 2>&1 && _owner=$(pacman -Qqo -- "${_file}" 2>/dev/null); then
      msg_error "${_file} is managed by ${_owner}. Use pacman or your AUR helper."
      return 1
    fi
  done
}

_install() {
  local _srcdir=""
  local _source_file _bash_completion_file _zsh_completion_file
  _check_targets

  # Prefer repository files when this installer is run locally.
  if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
    _srcdir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
  fi

  _resolve_source "${_srcdir}" "${_pkgname}"
  _source_file="${_resolved_source}"
  _resolve_source "${_srcdir}" "completions/${_pkgname}.bash"
  _bash_completion_file="${_resolved_source}"
  _resolve_source "${_srcdir}" "completions/_${_pkgname}"
  _zsh_completion_file="${_resolved_source}"

  local _file
  for _file in "${_source_file}" "${_bash_completion_file}" "${_zsh_completion_file}"; do
    if [[ ! -s "${_file}" ]]; then
      msg_error "Empty installation source: ${_file}"
      return 1
    fi
  done
  bash -n "${_source_file}"
  bash -n "${_bash_completion_file}"

  msg_info "Installing Bash completion -> ${_bash_completion_target}"
  install -DTm644 -- "${_bash_completion_file}" "${_bash_completion_target}"
  msg_info "Installing Zsh completion -> ${_zsh_completion_target}"
  install -DTm644 -- "${_zsh_completion_file}" "${_zsh_completion_target}"
  msg_info "Installing ${_pkgname} -> ${_target}"
  install -DTm755 -- "${_source_file}" "${_target}"
  msg_info "Done"
}

_uninstall() {
  local -a _targets=("${_target}" "${_bash_completion_target}" "${_zsh_completion_target}")
  local _removed=false
  local _file
  _check_targets

  for _file in "${_targets[@]}"; do
    if [[ -e "${_file}" || -L "${_file}" ]]; then
      msg_info "Removing ${_file}"
      rm -f -- "${_file}"
      _removed=true
    fi
  done

  if [[ "${_removed}" == false ]]; then
    msg_info "Nothing to remove"
    return
  fi

  msg_info "Done"
}

main() {
  trap cleanup EXIT

  if (($# > 1)); then
    msg_error "Too many arguments"
    usage
    return 2
  fi

  if (($# == 0)); then
    _install
    return
  fi

  if [[ "$1" == -u || "$1" == --uninstall ]]; then
    _uninstall
  elif [[ "$1" == -h || "$1" == --help ]]; then
    usage
  else
    msg_error "Unknown option: $1"
    usage
    return 2
  fi
}

main "$@"
