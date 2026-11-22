# Homebrew tap

Formulae for my projects.

## Keep Awake

A macOS menu bar app that keeps a MacBook awake for a set time, lid open or closed. See [dewierwan/keep-awake](https://github.com/dewierwan/keep-awake).

```sh
brew install dewierwan/tap/keep-awake && brew services start dewierwan/tap/keep-awake
```

Homebrew builds the app on your Mac, which takes about a minute, and needs macOS 13 or later. Then look for the eye icon in the menu bar.

Update:

```sh
brew upgrade dewierwan/tap/keep-awake && brew services restart dewierwan/tap/keep-awake
```

Remove:

```sh
brew services stop dewierwan/tap/keep-awake && brew uninstall dewierwan/tap/keep-awake
```
