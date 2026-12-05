# DocForge Hub

The catalog of the repositories built with
[DocForge](https://github.com/cesarcastrocuba/docforge), grouped by package.

DocForge is organized as a core and packages: Architecture, Career,
Presentations, Business and Generic. Each package has its own document types,
templates, commands, diagrams and standards, and the DocForge site shows one
invented sample of each type. The hub lists what goes further than a sample:
example repositories with whole worked cases, each released with its documents
and its own site.

| Site | What it holds |
| --- | --- |
| [DocForge](https://cesarcastrocuba.github.io/docforge/) | The tool: core, packages, types, templates, commands and samples |
| [DocForge Hub](https://cesarcastrocuba.github.io/docforge-hub/) (this repository) | The catalog: every released example repository, by package |
| Example sites | One per example repository, with its cases and downloads, such as [Solutions Architecture Examples](https://cesarcastrocuba.github.io/docforge-solutions-architecture/) |

## Catalog

| Package | Repositories |
| --- | --- |
| Architecture | [DocForge solutions architecture examples](https://github.com/cesarcastrocuba/docforge-solutions-architecture): six worked cases from the *Solutions Architecture Handbook* |
| Career | None yet; the [DocForge site](https://cesarcastrocuba.github.io/docforge/packs/curriculum/index.html) shows the samples |
| Presentations | None yet; the [DocForge site](https://cesarcastrocuba.github.io/docforge/packs/presentation/index.html) shows the samples |

Business and Generic do not take example repositories; their samples are on the
DocForge site. The catalog itself is `catalog/catalog.json`, and each entry
records the repository, its site, its latest release and the DocForge version
that built it.

## How a repository gets listed

A repository appears here only after it is released, and only under the
package its `family` names. Its release carries a `catalog-entry.json`; add it
with:

```bash
docforge hub add catalog-entry.json \
  --repository https://github.com/<owner>/<repo> \
  --site-url https://<owner>.github.io/<repo>/ \
  --version v1.0.0 --release-url https://github.com/<owner>/<repo>/releases/tag/v1.0.0
```

Open a pull request with the changed `catalog/catalog.json`. CI checks it
against the schema, which refuses an entry without a release, a package that
takes no repositories, or a document type DocForge does not know. Merging it
rebuilds the hub.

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
