# narrowstacks/homebrew-flexdrum

Homebrew casks for [Flexdrum](https://github.com/narrowstacks/flexdrum), scanning and film
conversion for Hasselblad/Imacon Flextight scanners.

```sh
brew install --cask narrowstacks/flexdrum/flexdrum   # the app, with flexctl
brew install --cask narrowstacks/flexdrum/flexctl    # only the command line tool
```

The two conflict, since both provide `flexctl`. The app updates itself (Sparkle), so
`brew upgrade` leaves it alone unless run with `--greedy`.

The casks are written by Flexdrum's release workflow when a release is published
(`.github/workflows/homebrew.yml` and `packaging/homebrew/` in the Flexdrum repository); edit the
templates there, not the files here.

Flexdrum is an independent project, not made or endorsed by Hasselblad.
