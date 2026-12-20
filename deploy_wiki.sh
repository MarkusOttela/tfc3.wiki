#!/usr/bin/env bash

# TFC - Onion-routed, endpoint secure messaging system
# Copyright (C) 2013-2026  Markus Ottela
#
# This file is part of TFC.
# TFC is free software: you can redistribute it and/or modify it under the terms
# of the GNU General Public License as published by the Free Software Foundation,
# either version 3 of the License, or (at your option) any later version.
#
# TFC is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
# without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR
# PURPOSE. See the GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along with TFC.
# If not, see <https://www.gnu.org/licenses/>.

# Refresh the GitHub wiki checkout and the local Transmitter Help from this master.

check_wiki_checkouts() {
    # Verify the master pages and the destination repository before taking the lock.
    local project_root="$1"
    local wiki_source="$2"
    local wiki_destination="$3"
    local wiki_license

    if [[ ! -f "${wiki_source}/Home.md" || ! -f "${wiki_source}/Help.md" ]]; then
        printf 'Expected Home.md and Help.md in %s\n' "${wiki_source}" >&2
        return 1
    fi
    wiki_license="$(cd -- "${project_root}" && venv/bin/python3 -c '
from src.gui.transmitter.help.help_files import TRANSMITTER_HELP_WIKI_LICENSE_PAGE
print(TRANSMITTER_HELP_WIKI_LICENSE_PAGE)
')" || return
    if [[ ! -f "${wiki_source}/${wiki_license}" ]]; then
        printf 'Expected %s in %s\n' "${wiki_license}" "${wiki_source}" >&2
        return 1
    fi

    if [[ "$(git -C "${wiki_destination}" rev-parse --show-toplevel)" != "${wiki_destination}" ]]; then
        printf 'Expected the GitHub wiki checkout at %s\n' "${wiki_destination}" >&2
        return 1
    fi
}

check_clean_wiki_checkout() {
    # Leave existing changes in the destination checkout for the user to resolve.
    local wiki_destination="$1"
    local wiki_status

    wiki_status="$(git -C "${wiki_destination}" status --porcelain --untracked-files=all)"
    if [[ -n "${wiki_status}" ]] || git -C "${wiki_destination}" rev-parse --verify --quiet MERGE_HEAD >/dev/null; then
        printf 'Commit or stash changes in %s before deploying the wiki.\n' "${wiki_destination}" >&2
        return 1
    fi
}

copy_wiki_snapshot() {
    # Mirror the master pages and assets into the temporary checkout.
    local wiki_source="$1"
    local checkout="$2"
    local unsupported_file

    rsync -a --delete --include='/*.md' --include='/images/***' --include='/files/***' --exclude='*' \
        "${wiki_source}/" "${checkout}/"
    unsupported_file="$(find "${checkout}" ! -type d ! -type f -print -quit)"
    if [[ -n "${unsupported_file}" ]]; then
        printf 'Wiki snapshots must contain regular files and directories.\n' >&2
        return 1
    fi
}

commit_github_wiki() (
    # Convert page links for GitHub and record the snapshot when its content changed.
    local project_root="$1"
    local checkout="$2"

    cd -- "${project_root}"
    venv/bin/python3 -m src.gui.transmitter.help.wiki_markdown "${checkout}"
    git -C "${checkout}" add -A
    if ! git -C "${checkout}" diff --cached --quiet; then
        git -C "${checkout}" commit -m 'Update wiki from master'
    fi
)

advance_github_wiki() {
    # Advance the destination only if its branch, commit and working tree still match.
    local wiki_destination="$1"
    local wiki_branch="$2"
    local wiki_head="$3"
    local checkout="$4"
    local wiki_status release

    wiki_status="$(git -C "${wiki_destination}" status --porcelain --untracked-files=all)"
    if [[ -n "${wiki_status}" || "$(git -C "${wiki_destination}" symbolic-ref HEAD)" != "${wiki_branch}" \
          || "$(git -C "${wiki_destination}" rev-parse HEAD)" != "${wiki_head}" ]]; then
        printf 'The GitHub wiki checkout changed during deployment. Run deploy_wiki.sh again.\n' >&2
        return 1
    fi

    release="$(git -C "${checkout}" rev-parse HEAD)"
    if [[ "${release}" != "${wiki_head}" ]]; then
        git -C "${wiki_destination}" merge --ff-only --no-overwrite-ignore "${release}"
    fi
}

remove_wiki_worktree() {
    # Remove the temporary checkout through Git before removing its staging directory.
    local wiki_destination="$1"
    local checkout="$2"

    if [[ -f "${checkout}/.git" ]]; then
        git -C "${wiki_destination}" worktree remove --force -- "${checkout}" || return
    fi
    rmdir -- "${checkout%/*}"
}


# ┌──────┐
# │ Main │
# └──────┘

main() (
    # Refresh the local Transmitter Help and GitHub wiki checkout from one snapshot.
    set -euo pipefail

    local wiki_source project_root wiki_destination
    local wiki_lock wiki_branch wiki_head stage checkout

    wiki_source="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
    project_root="${wiki_source%_wiki}"
    wiki_destination="${project_root}.wiki"

    # Lock the destination and remember the commit to which the update will apply.
    check_wiki_checkouts "${project_root}" "${wiki_source}" "${wiki_destination}"
    exec {wiki_lock}<"${wiki_destination}"
    flock "${wiki_lock}"
    wiki_branch="$(git -C "${wiki_destination}" symbolic-ref HEAD)"
    wiki_head="$(git -C "${wiki_destination}" rev-parse HEAD)"
    check_clean_wiki_checkout "${wiki_destination}"

    # Render Help from the same snapshot before making the GitHub-specific edits.
    stage="$(mktemp -d -t tfc-wiki-deploy.XXXXXXXX)"
    checkout="${stage}/checkout"
    trap 'remove_wiki_worktree "${wiki_destination}" "${checkout}"' EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM
    git -C "${wiki_destination}" worktree add --quiet --detach "${checkout}" "${wiki_head}"
    copy_wiki_snapshot "${wiki_source}" "${checkout}"
    bash "${project_root}/dev/personal/update_dev_wiki.sh" "${checkout}"
    commit_github_wiki "${project_root}" "${checkout}"

    advance_github_wiki "${wiki_destination}" "${wiki_branch}" "${wiki_head}" "${checkout}"
    printf 'GitHub wiki checkout is ready at %s\n' "${wiki_destination}"
)

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    main "$@"
fi
