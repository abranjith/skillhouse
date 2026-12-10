#!/usr/bin/env bash
set -eu

usage() {
    cat <<'EOF'
Usage: bash install.sh <skill> <codex|claude|gemini|antigravity|pi>
       bash install.sh <skill> --dest <directory>

Copies a skill from this checkout into <directory>/<skill>.
Each agent preset uses its global skills directory for the current user.
EOF
}

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

if [[ $# == 1 && ( $1 == --help || $1 == -h ) ]]; then
    usage
    exit 0
fi
if [[ $# -lt 2 ]]; then
    usage >&2
    exit 1
fi

skill=$1
[[ $skill =~ ^[a-z][a-z0-9-]{0,63}$ ]] || fail "Invalid skill name: $skill"

if [[ $2 == --dest ]]; then
    [[ $# == 3 && -n $3 ]] || fail 'Pass one directory after --dest.'
    destination_root=$3
else
    [[ $# == 2 ]] || fail 'Pass one agent preset or use --dest <directory>.'
    case $2 in
        codex) destination_root=$HOME/.agents/skills ;;
        claude) destination_root=$HOME/.claude/skills ;;
        gemini) destination_root=$HOME/.gemini/skills ;;
        antigravity) destination_root=$HOME/.gemini/config/skills ;;
        pi) destination_root=$HOME/.pi/agent/skills ;;
        *) fail "Unknown agent preset: $2. Use --help for options." ;;
    esac
fi

checkout=$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")
source_dir=$checkout/$skill
[[ -f $source_dir/SKILL.md ]] || fail "Skill not found in this checkout: $skill"
source_dir=$(realpath -- "$source_dir")
destination_root=$(realpath -m -- "$destination_root")
case $OSTYPE in
    msys*|cygwin*)
        source_dir=$(cygpath -u -- "$source_dir")
        destination_root=$(cygpath -u -- "$destination_root")
        shopt -s nocasematch
        ;;
esac
case $destination_root/ in
    "$source_dir/"*) fail 'Choose a destination outside the source skill directory.' ;;
esac

destination=${destination_root%/}/$skill
[[ ! -e $destination && ! -L $destination ]] || fail "Destination already exists: $destination"
mkdir -p -- "$destination_root"

# Stage beside the destination so a failed copy never exposes an incomplete skill.
staging=$(mktemp -d -- "${destination_root%/}/.skillhouse.XXXXXXXX")
staging=$(realpath -- "$staging")
[[ ${staging%/*} == "${destination_root%/}" ]] || fail 'Staging directory is outside the requested destination.'
trap 'rm -rf -- "$staging"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
cp -R -- "$source_dir" "$staging/$skill"
mv -nT -- "$staging/$skill" "$destination"
# Some versions of mv -n exit successfully when another install won the race.
[[ ! -e $staging/$skill ]] || fail "Destination already exists: $destination"
printf 'Installed %s to %s\n' "$skill" "$destination"
