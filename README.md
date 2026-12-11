# Homebrew tap for deckd

[deckd](https://github.com/Topazoo/deckd) runs an Elgato Stream Deck MK.2 as a live panel for development work on a
Mac.

```sh
brew install topazoo/deckd/deckd
deckd install -yes
```

Then quit and reopen the Stream Deck app. `deckd install -yes` copies the plugin into the Stream Deck app; run it
again after each `brew upgrade`. `deckd doctor` checks the setup and says what is missing.

The formula builds deckd from its tagged source with Go; no prebuilt binary is downloaded.
