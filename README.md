```md
# TheBoy's Server Guard

TheBoy's Server Guard is an advanced Garry's Mod security, anti-abuse, moderation, and performance addon designed especially for DarkRP servers.

It provides server-side protection, configurable exploit prevention, client integrity checks, prop abuse protection, screen grab tools, permission-based staff access, multilingual support, and built-in FPS/server optimization features through a modern in-game configuration panel.

## Features

- Modern in-game configuration menu
- Responsive UI for different screen resolutions
- Superadmin-only configuration access by default
- Custom user group permission system
- Permission-based staff tools
- Multi-language support:
  - English
  - Turkish
  - French
  - Russian
  - Spanish
- Net message protection
- Configurable blocked net message list
- Net message rate limiting
- Net message byte limit checks
- Burst spam detection
- Console command protection
- Configurable blocked console command list
- Dangerous Lua command protection
- Command spam rate limiting
- Server hardening for sensitive convars
- Forbidden chat message detection
- Forbidden player name detection
- Client probe system
- Known cheat global detection
- Suspicious hook name detection
- Suspicious client concommand detection
- Bad client convar watch list
- Evidence scoring system
- Configurable auto-punish threshold
- Evidence score decay
- Evidence logging
- Configurable punishments:
  - None
  - Kick
  - Ban
- Movement and speed anomaly detection
- Vertical velocity checks
- Damage abuse protection
- Restricted weapon pickup protection
- Server-side aim snap detection
- DarkRP salary cooldown protection
- DarkRP dropped money limit checks
- DarkRP cheque amount limit checks
- Entity spawn protection
- Prop spawn rate limiting
- Entity spawn rate limiting
- Explosive entity blocking
- Optional toolgun restriction
- Optional physgun restriction
- Optional property menu restriction
- Option to give physgun to all players
- Prop protection system
- Configurable blocked prop models
- Q-menu right-click prop blacklist actions
- Batch Q-menu blacklist support for selected models
- Secure server-side prop blacklist validation
- Protection against blocked prop model spawning
- Protection against props being placed inside players
- Held prop ghosting
- Configurable held prop transparency and color
- Prop freeze on physgun drop
- Prop kill abuse reduction
- Screen grab system
- In-game screen grab preview
- Screen grab saving to server data folder
- Staff screen grab player list
- Chat command support for screen grab
- Configurable screen grab quality, cooldown, chunk size, and upload limits
- Black screen capture detection
- Protected rank guard
- Protection against unauthorized protected rank changes
- Automatic protected rank restore option
- Configurable protected user groups
- Allowed admin addon source tokens
- Integrity scanner
- Startup integrity scan option
- Configurable scan limits
- Configurable ignored paths
- Suspicious Lua token scanner
- Staff bypass system
- Configurable bypass groups
- Client FPS boost system
- Optional aggressive client FPS mode
- Client decal cleanup
- Client shadow, gib, and ragdoll optimization
- Server cleanup for temporary ragdolls, gibs, and dropped weapons
- Configurable cleanup intervals and entity limits
- Persistent data-based configuration
- Built for DarkRP servers, but usable on sandbox-based servers

## Installation

1. Download or clone the addon.
2. Place the addon folder inside your Garry's Mod server addons directory:

```txt
garrysmod/addons/theboys_server_guard
```

3. Restart your server.
4. Join the server as a superadmin.
5. Open the configuration menu with:

```txt
tbsg_config
```

You can run the command from the client console.

## Basic Usage

After installing the addon, open the in-game configuration menu with:

```txt
tbsg_config
```

Only superadmins can access the full configuration menu by default.

From the menu, you can configure:

- General settings
- Language
- Punishments
- Net protection
- Movement protection
- Aim detection
- DarkRP limits
- Entity protection
- Prop protection
- Client probe checks
- Screen grab tools
- Blacklists
- Evidence scoring
- Rank protection
- Integrity scanning
- Performance optimization
- User group permissions

After changing settings, press **Save** in the menu.

## Language

The default language is English.

Supported languages:

- English
- Turkish
- French
- Russian
- Spanish

You can change the menu language from:

```txt
General > Language
```

## User Group Permissions

The addon includes a simple permission system for staff groups.

Example permission lines:

```txt
owner: menu, config, screengrab, integrity
moderator: menu, screengrab
```

Permissions can be edited from the in-game configuration menu.

Available permission examples:

```txt
menu
config
screengrab
integrity
*
```

A group with `config` permission can edit the full configuration.

A group with `screengrab` permission can use screen grab tools.

A group with `*` permission has all addon permissions.

## Screen Grab Usage

Staff with screen grab permission can open the menu and use the Screen Grab tab.

You can also use the chat command:

```txt
!screengrab
```

or:

```txt
/screengrab
```

The screen grab system can:

- Request a screenshot from a selected player
- Save the capture to the server data folder
- Display the latest capture inside the in-game menu
- Detect very dark or black screen captures
- Limit upload size and chunk size
- Apply request cooldowns

Screen grabs are saved under the configured data path, by default:

```txt
data/theboys_server_guard/screenshots
```

## Prop Protection

The addon includes prop protection features designed to reduce prop abuse and prop kill attempts.

It can:

- Block blacklisted prop models
- Prevent props from being spawned inside players
- Ghost held props
- Make held props transparent
- Change held prop color
- Freeze props when dropped with the physgun
- Rate limit prop spawning
- Rate limit entity spawning

Blocked prop models can be edited in the configuration menu.

You can also add or remove models from the blacklist directly from the Q menu:

1. Open the spawn menu.
2. Right-click a model.
3. Select the Server Guard blacklist option.

Batch selection is also supported. Select multiple models in the Q menu, then right-click to add or remove all selected models from the blacklist.

## Rank Protection

The protected rank guard helps prevent unauthorized addons from giving protected ranks such as:

```txt
superadmin
owner
```

You can configure:

- Protected user groups
- Allowed admin addon source tokens
- Automatic restore behavior

By default, common admin systems such as ULX, SAM, and xAdmin-style sources can be allowed through the source token list.

## Performance Optimizer

The addon includes both client-side FPS optimization and server-side cleanup tools.

Client FPS boost can apply settings such as:

- Multicore/threaded render settings
- Shadow reduction
- Gib reduction
- Ragdoll limit reduction
- Decal cleanup
- Optional aggressive FPS mode

Server cleanup can remove temporary entities such as:

- Old ragdolls
- Gibs
- Dropped weapons

The cleanup system avoids player props and avoids weapons currently owned by players.

You can configure performance settings from:

```txt
Performance
```

## Evidence System

The evidence system records suspicious activity and assigns score values.

Examples of evidence sources:

- Net abuse
- Console command abuse
- Client probe indicators
- Aim snap detection
- Movement anomalies
- Screen grab black frame detection
- Blocked prop abuse
- Integrity scanner findings

When a player reaches the configured auto-punish score threshold, the configured punishment can be applied automatically.

Punishment options:

```txt
none
kick
ban
```

## Data Files

The addon stores configuration and logs in the Garry's Mod data folder.

Default paths:

```txt
data/theboys_server_guard/config.txt
data/theboys_server_guard/logs.txt
data/theboys_server_guard/evidence.txt
data/theboys_server_guard/screenshots
```

## Recommended First Setup

After installing the addon:

1. Open the menu with `tbsg_config`.
2. Set your preferred language.
3. Review punishments.
4. Review staff bypass groups.
5. Add your staff user group permissions.
6. Review protected rank settings.
7. Review prop blacklist settings.
8. Configure screen grab access.
9. Enable or tune the performance optimizer.
10. Save the configuration.
11. Restart the server or change map once after the first setup.

## Notes

No anti-cheat can honestly guarantee perfect protection against every possible clientside cheat, because clientside code runs on the player's own machine.

TheBoy's Server Guard is designed with layered protection:

- Server-side exploit prevention
- Net and command protection
- Client probe checks
- Evidence scoring
- Behavior detection
- Screen grab tools
- Prop abuse protection
- Rank protection
- Integrity scanning
- Staff-controlled configuration

This layered approach helps reduce exploit attempts, detect suspicious behavior, and give staff practical tools to manage server security.
```
