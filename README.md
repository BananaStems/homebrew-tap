# Homebrew tap for critter

[critter](https://github.com/BananaStems/critter) is a local AI coding agent for Apple Silicon Macs. The model runs on your own Mac.

## Install

```
brew install bananastems/tap/critter
critter
```

The first line installs the tools. The second sets critter up: it downloads the AI model (about 31 GB) into `~/critter` and puts an icon on your Desktop. After that, `critter` or the icon opens it.

You need an Apple Silicon Mac with 32 GB of memory, macOS 13 or later and 40 GB of free disk space.

## Update

critter tells you when there is a new version and updates itself. `brew upgrade` keeps the tools and the `critter` command current.

## Remove

```
brew uninstall critter
```

This removes the command and the tools that only critter used. The folder `~/critter` stays, because your projects are in it. Copy what you want to keep, then delete it to free the space.
