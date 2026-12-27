# Render Deploys for TRMNL

Shows a Render service's recent deploys on a TRMNL screen, with merge commits trimmed to the PR title.

## Preview

Needs Docker. In zsh:

```sh
read -s "RENDER_API_KEY?Key: "; export RENDER_API_KEY
export RENDER_SERVICE_ID=srv-xxxx
bin/preview          # http://localhost:4567
```

## Check and upload

```sh
bin/trmnlp lint
bin/trmnlp test
bin/trmnlp login
bin/trmnlp push
```

## Files

- `src/settings.yml`: form fields and polling settings
- `src/shared.liquid`: the table, title trimming and status labels
- `src/full.liquid` and the other three layouts: pick which columns to show
- `.trmnlp.yml`: local preview settings
