# DocForge hub

The catalog and portal of the DocForge example repositories: what DocForge
makes, one page per document type, a diagram gallery, and every released
example repository.

## How a repository gets listed

A repository appears here only after it is released. Its release carries a
`catalog-entry.json`; add it with:

```bash
docforge hub add catalog-entry.json \
  --repository https://github.com/<owner>/<repo> \
  --site-url https://<owner>.github.io/<repo>/ \
  --version v1.0.0 --release-url https://github.com/<owner>/<repo>/releases/tag/v1.0.0
```

Open a pull request with the changed `catalog/catalog.json`; CI checks it
against the schema. Merging it rebuilds the portal.

## Build locally

```bash
uv tool install "docforge @ $(sed -n 's/^source = //p' docforge.lock)@$(sed -n 's/^ref = //p' docforge.lock)"
make site    # docforge hub check, docforge hub build, quarto render
```

The build makes no network request. The footer names the DocForge version and
the catalog date.

## Licence

The pages and build files are MIT (see `LICENSE`). Each example repository
keeps its own licence for its documents.
