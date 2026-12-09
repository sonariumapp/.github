#!/usr/bin/env bash
# render the org profile for each forge from README.template.md.
#
# github reads profile/README.md from a repo named .github.
# codeberg (forgejo) reads README.md from a repo named .profile.
#
# tokens:
#   {{base}}          -> https://<forge>/sonariumapp
#   {{app}}           -> the sonarium app repo on that forge, or git.cafe
#   {{app_license}}   -> license link for the app repo
#
# the website repo lives on github only, so its links and raw images are
# hardcoded in the template.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

src=README.template.md

render() {
  local out=$1 base=$2 app=$3 app_license=$4
  {
    printf '<!-- generated from README.template.md by scripts/render-profile.sh; edit the template, not this file -->\n\n'
    sed \
      -e "s#{{base}}#${base}#g" \
      -e "s#{{app_license}}#${app_license}#g" \
      -e "s#{{app}}#${app}#g" \
      "$src"
  } > "$out"
}

# codeberg: the app repo is not mirrored there yet, so point at git.cafe.
render README.md \
  https://codeberg.org/sonariumapp \
  https://git.cafe/sonariumapp/sonarium \
  https://git.cafe/sonariumapp/sonarium

# github: the app repo is sonariumapp/sonarium on github.
render profile/README.md \
  https://github.com/sonariumapp \
  https://github.com/sonariumapp/sonarium \
  https://github.com/sonariumapp/sonarium/blob/dev/LICENSE
