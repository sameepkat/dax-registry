# Dax Registry

Official marketplace registry for [Dax](https://dax.nascentlab.dev/) addons and themes.

## Usage

```bash
dax market refresh
dax market
dax install git-aliases
dax install zoxide
```

## Submitting an Addon or Theme

1. Host your addon or theme in a public GitHub repository with a `dax-pkg.janet` manifest:
   ```janet
   {:name "my-addon"
    :type "addon"          # "addon" or "theme"
    :version "0.1.0"
    :author "your-name"
    :description "Short description"
    :entry "init.janet"    # defaults to init.janet (addon) or theme.janet (theme)
    :license "MIT"}
   ```
2. Open a pull request adding **one file** at `packages/<your-addon>.janet` (do **not** edit `registry.janet` directly — it is auto-generated on merge):
   ```janet
   {:name "my-addon"
    :repo "owner/repo"
    :type "addon"
    :author "owner"
    :description "Short description"
    :tags ["addon"]}
   ```
