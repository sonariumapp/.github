#!/usr/bin/env bash
# render the org profile for each forge from README.template.md.
#
# github reads profile/README.md from a repo named .github.
# codeberg (forgejo) reads README.md from a repo named .profile.
#
# tokens:
#   {{base}}                        -> https://<forge>/sonariumapp
#   {{site_repo}}                   -> the website repo on that forge
#   {{app}}                         -> the sonarium app repo on that forge, or git.cafe
#   {{app_license}}                 -> license link for the app repo
#   {{raw:<repo|site>:<branch>:<path>}} -> raw file url; "site" resolves per forge
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

src=README.template.md

render() {
  local out=$1 base=$2 site_repo=$3 app=$4 app_license=$5 raw_prefix=$6 raw_mid=$7 site_raw=$8
  {
    printf '<!-- generated from README.template.md by scripts/render-profile.sh; edit the template, not this file -->\n\n'
    sed \
      -e "s#{{raw:site:#{{raw:${site_raw}:#g" \
      -e "s#{{raw:\([^:]*\):\([^:]*\):\([^}]*\)}}#${raw_prefix}/\1/${raw_mid}\2/\3#g" \
      -e "s#{{site_repo}}#${site_repo}#g" \
      -e "s#{{base}}#${base}#g" \
      -e "s#{{app_license}}#${app_license}#g" \
      -e "s#{{app}}#${app}#g" \
      "$src"
  } > "$out"
}

# codeberg: the app repo is not mirrored there yet, so point at git.cafe.
render README.md \
  https://codeberg.org/sonariumapp \
  https://codeberg.org/sonariumapp/sonarium-site \
  https://git.cafe/sonariumapp/sonarium \
  https://git.cafe/sonariumapp/sonarium \
  https://codeberg.org/sonariumapp \
  raw/branch/ \
  sonarium-site

# github: the website repo is sonariumapp.github.io, the app is sonariumapp/sonarium.
render profile/README.md \
  https://github.com/sonariumapp \
  https://github.com/sonariumapp/sonariumapp.github.io \
  https://github.com/sonariumapp/sonarium \
  https://github.com/sonariumapp/sonarium/blob/dev/LICENSE \
  https://raw.githubusercontent.com/sonariumapp \
  '' \
  sonariumapp.github.io
