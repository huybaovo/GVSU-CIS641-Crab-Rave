# Overview
The purpose of this document is to outline the software requirement specifications of the 2D platformer game. This document will outline the functional and non-functional requirements to be met when creating the game.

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

## User Training & Onboarding Plan
Becuase this software is a standalone 2D game and not a complex enterprise software, training focuses on frictionless player onboarding with zero-learning-curve UI design:

### Self-Guide First-Time User Experience
* 

## Ecosystem & Software Integration Plan


## Issue Discovery & Resolution Plan


# Traceability links

## Use Case Diagram Traceability

## Class Diagram Traceability

## Activity Diagrame Traceability

## CRC Traceability

# Software Artifacts