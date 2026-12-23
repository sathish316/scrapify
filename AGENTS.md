# scrapify

ScrApify is a Ruby gem that builds read-only APIs by scraping static HTML
pages: a class that includes `Scrapify::Base` declares a page URL, attributes
by CSS or XPath and a key, then gets finders (`all`, `find`, `first`, `last`,
`count`). It also ships `Jsonify`, a Rack app that serves those models as JSON.
Used by the APIfy example apps jsonify_rack_example and jsonify_rails_example.

## Commands

```sh
bundle install
bundle exec rake spec    # RSpec suite (CI runs it on Ruby 3.4 and 4.0)
gem build scrapify.gemspec
```

## Layout

- `lib/scrapify.rb`, `lib/scrapify/`: `Base` (model DSL and finders), `Scraper`, exceptions, version
- `lib/jsonify.rb`: the Rack app that exposes a model's index and show as JSON
- `spec/`: specs, with shared examples in `spec/shared/` and test models that stub the scraped page
- `examples/`: scraper models for real sites (may be out of date with those sites)

## Conventions

- Specs stub the HTML, so they must not need network access.
- This is a published gem: keep `Scrapify::Base` and `Jsonify` backward compatible unless a change is agreed, and bump `lib/scrapify/version.rb` for a release.
- The gem packages `git ls-files`, minus the agent files (`.agents`, `.claude`, `AGENTS.md`, `CLAUDE.md`, `.gitmodules`).

<!-- agentic-engineering:skills:start (managed by apify-commons/agentic-engineering-setup.sh) -->
## Agent skills

Skills live in `.agents/skills`, and `.claude/skills` is a symlink to it.
`.agents/skills.yaml` lists them: the pstack skills (start with `poteto-mode`,
which picks the right workflow for a task), the `pdlc-*` product development
skills, and `ponytail-review` for reviewing a change before a PR.

The skills come from git repos pinned as submodules in `.agents/skills-repos`,
which `git clone --recurse-submodules` leaves out. After cloning, and after editing `.agents/skills.yaml`, run
`.agents/install-skills.sh`. Don't edit files under `.agents/skills-repos`:
change a source's `ref` in `.agents/skills.yaml` instead. A skill made for this
repo alone goes in `.agents/skills/<name>/SKILL.md` as a normal folder.
Skills that need per-repo settings (the `pdlc-*` skills) keep them under
`config:` in `.agents/skills.yaml`, which is committed.
<!-- agentic-engineering:skills:end -->
