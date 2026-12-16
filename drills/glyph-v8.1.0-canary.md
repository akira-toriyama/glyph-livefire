# glyph v8.1.0 canary

A pull request opened against `main` with `?` where its title's sigil goes,
after fleet-sync moved this repository's callers to glyph v8.1.0. The pinned
`pr-verdict.yml` writes the highest sigil among the pull request's commits
into the title, and `lint.yml` judges the title by that sigil.

This commit carries a patch sigil, so the title should end up with `~`.
