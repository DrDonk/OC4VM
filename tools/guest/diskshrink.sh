#!/usr/bin/env bash
# {{VERSION}}-{{COMMIT}}
# SPDX-FileCopyrightText: © 2023-2026 David Parsons
# SPDX-License-Identifier: MIT

# Enable debug mode if DEBUG environment variable is set to any non-empty value
[[ -n "$DEBUG" ]] && set -x

# Provide custom colors in Terminal for status and error messages
msg_status() {
  printf '\033[0;32m%s\033[0m\n' "$1"
}

msg_warning() {
  printf '\033[0;33m%s\033[0m\n' "$1"
}

msg_error() {
  printf '\033[0;31m%s\033[0m\n' "$1" >&2
}

msg_status "OC4VM VMware Disk Shrink"

msg_warning "VMware disk shrinking started"
vmware-vdiskmanager -k macos.vmdk
msg_status "VMware disk shrinking completed"

exit 0
