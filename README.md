# freebuild Slayer System
An advanced mini-game system for freebuild.

This is freebuild port of Blockland's [Gamemode_Slayer](https://blockland.online/rtb/addons/3755/slayer)

# Key features

* Lives system - Limit lives amount per player for each round!
* Various gamemodes & rules - Currently supports: Deathmatch, Team Deathmatch & Last Man Standing
* Round system
* Team spawners - Adds team spawners to the bricks catalog!

# Installing

Download this repo or clone it directly to the game's mod folder. Enable it in the server settings and you're good to go.

# How to use it

## Starting

In order, to start; you have to run `Slayer:Start()` in the _server_ context. Make sure you have necessary settings before you start. Each preference update forcefully resets the currently running round.

## Stopping

To stop the current Slayer mini-game; simply run `Slayer:Stop()` in the console in the _server_ context.

# Issue reporting

This mod is under development and it's very unstable right now. Feel free to file issues in the issue tracker.

# Credits

* Original Add-on from Blockland was made by **Greek2Me**
* Port to freebuild was made by **HeavyBro**