# An old release run started again

2026-12-29: `handcopy-probe.yml` ran glyph built from its branch `wo/stale-release-run` at
`96e9b60`, main's tip (run 52481607424), and wrote the rolling draft there. This commit moves main
past that one, so that "Re-run all jobs" on the same run is an old run: the draft has to stay at
this commit. GitHub re-runs a run at the commit it first ran at.
