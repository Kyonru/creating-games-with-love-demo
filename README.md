# Creating Games with LÖVE

This is the code for the talk "Creating Games with LÖVE" at BarCamp 2025.

Checkout the [slides](https://github.com/Kyonru/love2d-barcamp) for the talk.

[https://love2d-barcamp.up.railway.app](https://love2d-barcamp.up.railway.app)

## Setup

- Install [Love 2D](https://www.love2d.org/)
- Run `love game/` to start the game
  - `love` is the executable for Love 2D.
  - You can use the `launch.json` file to run the game or the debugger (see below).

### .vscode

The `.vscode` folder contains project specific configuration.

- `extensions.json`: Contains the list of recommended extensions
- `launch.json`: Contains the settings for running the game or launching the debugger
  - Modify the `program` property to point to the `love` executable on your system.
- `tasks.json`: Contains the settings for building the game

You can configure additional settings and individual preferences via your own `.vscode/settings.json` that is excluded version control.
