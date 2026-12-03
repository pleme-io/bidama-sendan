# bidama-sendan

sendan (船団, a fleet) is the distribution of the blue bidamas that a fleet of machines runs on: Nix from blue (kakehashi), split-horizon DNS (toride), VPN detours (ukai), proxies (keiyu), credential diagnosis (shinsatsu) and history lenses (utsushi).

Each member is its own bidama in its own repository: pleme-io/bidama-kakehashi, -toride, -ukai, -keiyu, -shinsatsu and -utsushi. This repository holds no copy of them. Its Bluefile pins each one with `source(...)`, and `blue lock .` writes the pins into `Bluefile.lock`. The fleet commands (souji, tehai, kijun, kirikae, keiyu, ukai, toride) are `app(...)` rows over those pins, each a `packages.<name>` and an `overlays.default` entry.

To use a member in your own project, pin its repository, not this one: `source("toride", "github:pleme-io/bidama-toride", "bidamas")`, then `use("toride")`. A `use("sendan/<level>")` no longer resolves: blue does not pass a source's own sources on to its consumers.
