# Install deckd on a Mac

Try the [interactive demo](https://topazoo.github.io/deckd/) or use these commands for a 15-key Elgato Stream Deck MK.2.
You need macOS 13 or later, the Elgato Stream Deck app 7.1 or later and [Homebrew](https://brew.sh/).

```sh
brew tap topazoo/deckd
brew trust --formula topazoo/deckd/deckd
brew install topazoo/deckd/deckd
deckd install -console -yes
```

Quit and reopen the Stream Deck app. Accept the new profile if prompted. Try **Tools → Easel → Night Shift**.
For the classic layout on a fresh Mac, use `deckd install -yes` instead of the last line.

## Already using deckd?

```sh
brew update
brew upgrade topazoo/deckd/deckd
deckd install -yes
```

Restart the Stream Deck app after each update. If you already loaded the calls extension, reload it in the browser.
The installer leaves existing settings alone. To switch layouts, [edit your Home grid](https://github.com/Topazoo/deckd/blob/main/docs/console.md#existing-settings).
Run `deckd --version` and `deckd doctor` to check the installed builds.

## Connect a chat or make a key

[Set up Claude Code or Codex](https://github.com/Topazoo/deckd/blob/main/docs/easel.md#local-client-configuration)
or [try the sample layouts](https://github.com/Topazoo/deckd/tree/main/examples/tour).
The formula builds deckd from tagged Go source and includes the matching SDKs, examples, client skill and guides under
`$(brew --prefix topazoo/deckd/deckd)/share/deckd`. No personal layout, credentials or chat settings ship with the tap.
