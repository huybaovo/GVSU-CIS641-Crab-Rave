# Overview
The purpose of this document is to outline the software requirement specifications of the 2D platformer game. This document will outline the functional and non-functional requirements to be met when creating the game. Additionally, this document will also outline change of management plan.

## Functional Requirements

### Player Movement

| ID | Requirement |
| :-------------: | :----------: |
| FR01 | When the user presses and holds either the Up Arrow key or the ‘W’ key, the player avatar shall move upward along the Y-axis at the designated movement speed until the key is released. |
| FR02 | When the user presses and holds either the Left Arrow key or the "A" key, the player avatar shall move left along the X-axis at the designated movement speed until the key is released. |
| FR03 | When the user presses and holds either the Right Arrow key or the "D" key, the player avatar shall move left along the X-axis at the designated movement speed until the key is released. |
| FR04 | When the player avatar is in the air, the character be affected by a gravity of 1500 px/s until the player lands on a platform object. |
| FR05 | When no key is pressed, the player avatar shall move at a velocity of -100 px/s. |

### Level/Stage
| ID | Requirement |
| :-------------: | :----------: |
| FR06 | The game stage shall scroll automatically along the horizontal X-axis between (0, 0) and (1150, 0) at a constant velocity of -37 px/s, while background layers loop seamlessly via Parallax2D. |
| FR07 | The player character's collision boundaries shall resolve physical contact with all static environment geometry to prevent visual overlap or pass-through. |
| FR08 | The application shall stop the active level immediately when the player avatar's collision box intersects with a designated death zone Area2D entity. |
| FR09 | During active gameplay in main.tscn, each platform shall move horizontally along the negative X-axis at a constant velocity of -100 px/s. |
| FR10 | When a platform exits the visible camera viewport, the application shall instantiate or reposition a new platform off-camera at the departing platform's X-position plus 868 pixels. |

### Home/Main Menu
| ID | Requirement |
| :-------------: | :----------: |
| FR11 | When the user activates the "Play!" button inside main_menu.tscn, the application shall unload the current scene and load main.tscn. |
| FR12 | When the "Leaderboard!" button is pressed, the application shall transition to the leaderboard.tscn scene |
| FR13 | When the user presses the "Exit!" button on main_menu.tscn, the application shall terminate the game session and close the window cleanly. |
| FR14 | The background image in main_menu.tscn shall be rendered using a static, non-interactive Sprite2D node displaying a .png texture, without attached collision shapes, scripts, or input-handling callbacks. |
| FR15 | When the user's mouse cursor hovers over an interactive button, the button's color palette shall visibly darken to provide clear visual focus feedback, and revert to its default state once the cursor leaves the button's bounds. |

### Coins
| ID | Requirement |
| :-------------: | :----------: |
| FR16 | When the player avatar's collision box intersects with a coin entity's (coin.tscn) collision box, the application shall trigger playback of the drop-coin.mp3 audio effect. |
| FR17 | Every 2 seconds, upon a Timer node reaching timeout during active gameplay in main.tscn, the application shall instantiate a coin entity (coin.tscn) and add it to the active scene tree. |
| FR18 | When a coin entity (coin.tscn) exits the visible camera viewport, the application shall safely remove the coin entity from the active scene tree and free its allocated memory. |
| FR19 | When the player avatar's collision box intersects with a coin entity's (coin.tscn) collision box, the coin entity shall disable its collision box to prevent duplicate triggers. |
| FR20 | Every time the player avatar's collision box intersects with a coin entity's (coin.tscn) collision box, the score label UI shall increment by 1.

### Game Over HUD
| ID | Requirement |
| :-------------: | :----------: |
| FR21 | While main.tscn is the active scene and the player avatar has not intersected with any designated death zone Area2D entity, the Game Over HUD shall have its visible property set to false. |
| FR22 | When the player avatar intersects with a designated death zone Area2D entity, the Game Over HUD shall set its visible property to true. |
| FR23 | When the user clicks the "Back!" button on the Game Over HUD, the application shall unload the current scene and load main_menu.tscn. |
| FR24 | When the user clicks the "Submit Score!" button on the Game Over HUD, the application shall save the player's name and final score to leaderboard.json within Godot's user:// directory. |
| FR25 | Upon writing the score entry to leaderboard.json, the application shall unload the current scene and load leaderboard.tscn. |
| FR26 | When the username entry LineEdit node is left blank (or contains only whitespace) upon clicking "Submit Score!", the application shall default the submitted player name to "Player". |

### Leaderboard
| ID | Requirement |
| :-------------: | :----------: |
| FR27 | Upon loading leaderboard.tscn, the application shall read the saved score records from leaderboard.json within Godot's user:// directory. |
| FR28 | The application shall sort all retrieved leaderboard entries in descending numerical order by score and display the top 5 entries in the leaderboard UI, showing each entry's rank, player name, and score. |
| FR29 | If leaderboard.json does not exist or contains zero recorded entries when leaderboard.tscn loads, the application shall display an empty leaderboard list UI without throwing runtime errors. |
| FR30 | When two or more leaderboard entries have identical scores, the application shall preserve a consistent tie-breaking order (such as displaying the earlier recorded entry higher) without omitting entries. |
| FR31 | When the user activates the "Back!" button inside leaderboard.tscn, the application shall unload the current scene and load main_menu.tscn. |

## Non-Functional Requirements

### Peformance
| ID | Requirement |
| :-------------: | :----------: |
| NFR01 | The game engine shall maintain a minimum framerate of 60 frames per second on a Window 11 OS desktop at 1080p resolution. |
| NFR02 | The initial loading screen between main menu and gameplay stage shall be completed in less than 5 seconds. |
| NFR03 | The game shall not exceed  4 GB of maximum runtime memory allocation during continuous level execution. |
| NFR04 | Upon launching the game executable on target Windows 10 hardware, the application must initialize and render main_menu.tscn in an interactive state within 5 seconds. |
| NFR05 | Platform movement and collision detection must remain consistent at -100 px/s regardless of rendering frame rate fluctuations (delta-time scaled), with zero visual jitter or collision tunneling at 60 FPS or higher. |

### Compatibility
| ID | Requirement |
| :-------------: | :----------: |
| NFR06 | The source code and project architecture shall be fully compatible with GODOT 4.7.2 without requiring custom engine source recompilation. |
| NFR07 | The game must launch directly from a standalone executable (.exe) on Windows 10 (64-bit) without requiring administrative privileges or system-level installation. |
| NFR08 | The game shall store all save data within Godot's standard user:// directory, functioning properly even when the executable is located in read-only directories or paths cointaining non-ASCII characters. |
| NFR09 | The game shall seamlessly detect and support standard USB and wireless QWERTY keyboard input on Windows 10 (64-bit), registering key presses immediately upon launch or hot-plugging without requiring manual driver configuration or a game restart. |
| NFR10 | The standalone executable (.exe) shall run natively on Windows 11 (64-bit) with identical functionality and performance to Windows 10, without requiring Windows Compatibility Mode, administrative privileges, or third-party runtime installations. |

### Reliability
| ID | Requirement |
| :-------------: | :----------: |
| NFR11 | The application shall operate without unhandled runtime exceptions, engine freezes, or unexpected crashes across continuous gameplay sessions lasting at least 60 minutes and through 25+ consecutive scene transitions. |
| NFR12 | Repeated instantiation and cleanup of dynamic game entities shall not cause unbounded RAM or VRAM growth over extended play sessions, keeping total memory footprint within ±15% of baseline after initial level load. |
| NFR13 | If leaderboard.json in user:// is missing, empty, or contains corrupted JSON data upon launch or score submission, the application shall handle the read/write error gracefully without crashing and regenerate a valid default file structure. |
| NFR14 | Fixed-timestep physics calculations (_physics_process) shall remain deterministic regardless of variable rendering frame rates, preventing the player avatar from tunneling through platforms or bypassing death zone Area2D triggers. |
| NFR15 | The game shall recover cleanly without audio desynchronization, frozen timers, or unresponsive keyboard input when the Windows 10/11 application window loses focus (Alt+Tab), is minimized, and is subsequently restored. |

### Maintainability
| ID | Requirement |
| :-------------: | :----------: |
| NFR16 | The player character must be encapsulated as a self-contained scene (player.tscn) with zero hard-coded node path dependencies on parent level scenes, allowing it to be instantiated and tested independently in isolation. |
| NFR17 | The coin collectible must be encapsulated as an independent, reusable scene (coin.tscn) communicating via signals rather than direct parent references, enabling multiple instances to be spawned or modified without altering level scripts. |
| NFR18 | All GDScript files shall enforce explicit static typing for variables, function parameters, and return types, and follow the official Godot GDScript Style Guide without producing parser warnings in the Godot 4.7.2 editor. |
| NFR19 | Inter-node and cross-scene communication (such as coin pickup events, death zone triggers, and UI score updates) shall utilize Godot signals or autoload singletons rather than brittle hardcoded relative node paths |
| NFR20 | All project resources shall be organized into clearly separated, domain-specific directories (e.g., res://scenes/, res://scripts/, res://assets/sfx/) using consistent snake_case naming conventions, with zero orphaned or broken resource dependencies. |

### Modifiability
| ID | Requirement |
| :-------------: | :----------: |
| NFR21 | The collectible (coin.tscn) and hazard (Area2D death zone) entities shall inherit from base scenes or shared interfaces so developers can introduce new item types without modifying core player or score-tracking scripts. |
| NFR22 | Sound effects and textures shall be referenced via inspector-assigned resource properties or audio buses rather than hardcoded file paths in scripts, allowing asset swaps without code changes. |
| NFR23 | The entity spawner in main.tscn (FR-17) shall instantiate items from an Inspector-configurable array of PackedScene resources with weighted probabilities, enabling designers to add new collectible or platform variations without altering timer or spawn-loop code. |
| NFR24 | All player keyboard controls shall be bound through Godot's Project Settings → Input Map action names (e.g., move_jump, ui_accept) rather than hardcoded physical KEY_* constants, enabling key rebinding or secondary control additions without modifying gameplay logic. |
| NFR25 | The leaderboard.json serialization logic shall parse entries using key-value dictionaries so additional metadata fields (such as timestamps, difficulty modes, or coins collected) can be added in future updates while remaining backward-compatible with older save files. |

# Change Mangement Plan
This section will be about an outline defining the plan on integrating Adventure On the Beach into an organization’s existing software ecosystem. This is to be deployed internally for employee recreation or wellness breaks introducing new software into a corporate environment requires minimizing technical friction and respecting workstation policies.

## User Training & Onboarding Plan
Becuase this software is a simple standalone 2D game and not a complex enterprise software, training focuses on frictionless player onboarding, intuitive UI design, and learning through gameplay exploration rather than formal instruction.

### Self-Guide First-Time User Experience
This application is designed to deliver an intuitive, single-click entry point via the "Play" button on main_menu.tscn with no external manuals or tutorials required to begin. All navigation buttons are clearly labeled so users immediately know which scene they are transitioning to. While the game does not clutter the screen with tutorial pop-ups, it relies on standard, familiar 2D platformer control conventions (WASD and Arrow Keys for movement and jumping) so users can instinctively control player.tscn inside main.tscn within seconds.

### In-Game Visual Affordances & Feedback:
As this is a standalone 2D game, Players learn the game's mechanics organically through environmental, audio, and visual cues rather than walls of text. Distinct character silhouettes, continuous animation loops on coin.tscn, and immediate feedback from score counter updates, sound effects, and visual animations upon collecting items—reinforce cause-and-effect interactions to allow new players to master the objective naturally.

### Bundled Lightweight Quick-Start Documentation
With the game application, a very simple text file README.txt is packaged alongside the project in the source folder covering how the user can run the project themselves and also includes the control mapping scheme of the game.

## Ecosystem & Software Integration Plan
To ensure the game runs smoothly within standard Windows 10 and Windows 11 environments without interfering with existing corporate tools or requiring invasive setup procedures, the build adheres to a set isolation and compatibility standards.

### Zero-Dependency Standalone Packaging
Store all save leaderboard save data strictly within Godot's user:// directory (%APPDATA%\Godot\app_userdata\AdventureOntheBeach), avoiding restricted C:\Program Files write permissions or Windows Registry modifications. Users and IT administrators do not need to install the Godot engine, Visual C++ redistributables, or external runtime libraries, eliminating dependency conflicts with existing workstation software. If needed, Godot engine can be installed as an alternative way to run the Godot game project.

### Standardized OS File & Directory Compliance
All persistent leaderboard and save data is stored strictly within Godot's user:// directory (%APPDATA%\Godot\app_userdata\AdventureOntheBeach). By keeping runtime writes inside the user's local profile directory, the application avoids restricted C:\Program Files write permissions, requires zero Windows Registry modifications, and runs cleanly under standard, non-administrator user accounts.

### Hardware & Display Compatibility
Game is configured to Godot's viewport stretch mode (canvas_items / keep aspect ratio) so the game scales cleanly across standard 1080p/1440p Windows monitors, windowed/fullscreen toggles, and standard USB/Bluetooth HID input devices (keyboards and gamepads).

### Clean Uninstallation
Distribution is portable and isolated to its release folder and %APPDATA%, removing the software requires no uninstaller wizard and leaves behind no orphaned background services. Users or IT staff can cleanly remove the application simply by deleting the game folder and, if desired, removing the AdventureOntheBeach data folder inside %APPDATA%.

## Issue Discovery & Resolution Plan
To ensure that any bugs, crashes, or usability problems discovered after deployment are captured and resolved reliably, the project establishes a structured post-release maintenance workflow.

### Centralized Defect Tracking
All post-deployment issues—whether reported by end users or identified during ongoing testing—are logged in a centralized, version-controlled issue tracker (such as GitHub Issues). Each report follows a standardized format capturing the build version, Windows OS version, affected scene (e.g., main_menu.tscn, main.tscn), steps to reproduce, and expected versus actual behavior.

### Diagnostic Logging & User Reporting
To help users report issues accurately without needing technical debugging skills, the release build retains Godot’s file-logging system, writing runtime errors and warnings automatically to %APPDATA%\Godot\app_userdata\AdventureOntheBeach\logs\. Alongside the README.txt contact instructions, users can easily locate and attach their generated godot.log file when submitting a bug report, giving developers immediate visibility into the root cause.

### Patch Delivery & Verification
As core gameplay elements (player.tscn, coin.tscn) are built as independent, encapsulated scenes, bug fixes can be isolated to specific scripts without destabilizing unrelated features. Once a fix is implemented, it undergoes testing on clean Windows 10 and Windows 11 test environments to verify both the fix and core gameplay stability before being packaged and redistributed as a numbered patch release (e.g., v1.0.1).

## Traceability links
This section is linking artifacts created for the project and connecting them to requirement IDs to have a traceable documentation of how system works.

## Use Case Diagram Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [userDiagram.pdf](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/userDiagram.pdf) | Start Menu Navigation | FR11-15, FR31 |
| [userDiagram.pdf](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/userDiagram.pdf) | User Plays Platformer Game | FR01-05, FR06, FR09 FR23 |

## Class Diagram Traceability
| Artifact Name | Requirement ID |
| :-------------: |:----------: |
| Player | FR01-05, NFR16, NFR18, NFR20, NFR24 |
| Platform/InfiniteWorld | FR08, FR09, FR10, NFR19 |
| Coin/Collectable | FR16-20, NFR17 |
| Game/Scenario | FR06-10, NFR23 |
| Background | FR06 |
| Camera | FR07 |

## Activity Diagrame Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [main_menu.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/main_menu.gd) | Browse Main Menu | FR11-13 |
| [leaderboard.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/leaderboard.gd) | Show Leaderboard | FR27-31 |
| [main.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/main.gd) | Run Game to Game Over | FR07, FR08, FR21-23 |
| [tile_map_layer.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/tile_map_layer.gd) | Platform Loops Infinitely | FR06, FR09, FR10 |

## CRC Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [player.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/player.gd) | Player | FR01-05 |
| [tile_map_layer.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/tile_map_layer.gd) | Platform | TBD |
| [main_menu.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/main_menu.gd) | Main Menu | FR11-15 |
| [main.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/main.gd) | Game | TBD |
| [coin.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/coin.gd) | Collectable | TBD |

## Object Diagram Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [main.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/main.gd) | mainScene: Scenario | FR17 |
| [tile_map_layer.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/tile_map_layer.gd) | platform1, platform2: Platform | TBD |
| [coin.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/coin.gd) | coin1, coin2: Coin | FR18 |

## State Machine Diagram Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [player.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/player.gd) | Control Movement | FR01-05 |

## Sequence Diagram Traceability
| Artifact ID | Artifact Name | Requirement ID |
| :-------------: | :----------: | :----------: |
| [coin_spawner.gd](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/scripts/coin_spawner.gd) | Generate/Request Coin | FR17 |

# Software Artifacts
The purpose of this section is to provide shortcuts to artifacts used for traceability and also link to the zip folder containing the game in a zip file.

* [Use Case Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/userDiagram.pdf)
* [Activity Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/userDiagram.pdf)
* [CRC](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/CRC.pdf)
* [First Class Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/classDiagram.pdf)
* [Class Diagram UML of Project](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/projectUML.pdf)
* [Object Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/objectDiagramProject.pdf)
* [State Machine Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/stateMachine.pdf)
* [Sequence Diagram](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/artifacts/sequenceDiagram.pdf)
* [Adventure On The Beach Game .zip File With Executable](https://github.com/huybaovo/GVSU-CIS641-Crab-Rave/blob/main/src/2d-platformer/AdventureOnTheBeach.zip)