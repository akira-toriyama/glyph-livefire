# t-d65p: version-preview follows a retitle

The hub's `fleet/version-preview.yml` gains `edited` among its `pull_request`
types (akira-toriyama/.github#339). This pull request opens with a computed
title, then is retitled by hand to `?` with no push; the run the retitle starts
is expected to write the sigil back.

The commits inside carry `=` and `~`, so the computed sigil is `~`.
