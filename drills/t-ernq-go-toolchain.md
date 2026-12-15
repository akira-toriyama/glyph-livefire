# t-ernq: the hub's go-toolchain-bump, fired here

The hub's `go-toolchain-bump` writer was fired at this repository on
2026-12-15 before it reached any other. The cases and their run ids are in
the task body:
https://github.com/akira-toriyama/projects/blob/main/.furrow/bodies/t-ernq.md

This file is itself a round: it moves `main` without touching `go.mod`, so the
next run has to rebuild the writer's held pull on the new tip (case P4).

Hand-opened round for F3: a draft, and a commit that is not the bot's
