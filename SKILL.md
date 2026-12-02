---
name: godot
description: >-
  This skill should be used when the user asks about "Godot", "Godot 4",
  "Godot Engine", "GDScript", "Godot C#", "project.godot", ".tscn", ".tres",
  "Godot nodes and scenes", "Godot signals", "Godot autoload",
  "CharacterBody2D", "CharacterBody3D", "Godot physics", "Godot TileMap",
  "Godot UI", "Godot shaders", "Godot animation", "Godot multiplayer",
  "Godot RPC", "ENetMultiplayerPeer", "Godot networking", "Godot export",
  "Godot Android export", "Godot iOS export", "Godot web export",
  "Godot dedicated server", "Godot headless", "GDExtension",
  "Godot editor plugins", "Godot XR", "Godot performance",
  "upgrading to Godot 4", or any topic related to building, scripting,
  exporting, or debugging games with the Godot Engine.
version: 0.1.0
---

# Godot Engine Documentation

Reference for Godot Engine 4, auto-generated from the official docs at https://docs.godotengine.org/.

The `references/` directory contains the full, unmodified `.rst` pages from https://github.com/godotengine/godot-docs (`getting_started`, `tutorials`, `about`), taken from the docs branch of the latest stable Godot release and updated daily. `references/.docs-version` gives the branch, release and commit.

## How to Use

1. Identify the topic from the user's question and read the matching file or folder from the tables below. Every folder has an `index.rst` that lists its pages.
2. For the API of one class (methods, properties, signals, enums), fetch the class reference live (see Live Fetching). It is not stored in this skill.
3. **Write Godot 4 code.** Many examples online are Godot 3 and no longer work. See the Godot 3 to 4 table below and `references/tutorials/migrating/upgrading_to_godot_4.rst` for renamed classes.
4. Check the user's version (`godot --version`, or `config/features` in `project.godot`). If it differs from the branch in `references/.docs-version`, check `references/tutorials/migrating/` and live-fetch from the matching docs branch.
5. Pages are reStructuredText. A `.. tabs::` block holds the same example as `.. code-tab:: gdscript` and `.. code-tab:: csharp`. A `:ref:` link such as `doc_high_level_multiplayer` points to the page that starts with `.. _doc_high_level_multiplayer:`; `class_<Name>` links point to the class reference.
6. For troubleshooting, check `references/tutorials/troubleshooting.rst` and `references/about/faq.rst` first.

## Reference Files

### Getting Started

| Topic | File |
|-------|------|
| What Godot is, key concepts, first look at the editor | **`references/getting_started/introduction/`** |
| Nodes, scenes, instancing, first script, input, signals | **`references/getting_started/step_by_step/`** |
| Full 2D game tutorial | **`references/getting_started/first_2d_game/`** |
| Full 3D game tutorial | **`references/getting_started/first_3d_game/`** |

### Scripting

| Topic | File |
|-------|------|
| GDScript language reference | **`references/tutorials/scripting/gdscript/gdscript_basics.rst`** |
| GDScript static typing | **`references/tutorials/scripting/gdscript/static_typing.rst`** |
| GDScript exports (`@export`) | **`references/tutorials/scripting/gdscript/gdscript_exports.rst`** |
| GDScript style guide | **`references/tutorials/scripting/gdscript/gdscript_styleguide.rst`** |
| GDScript warnings | **`references/tutorials/scripting/gdscript/warning_system.rst`** |
| C# / .NET | **`references/tutorials/scripting/c_sharp/`** |
| GDExtension (C++) | **`references/tutorials/scripting/cpp/`** |
| Autoloads (singletons) | **`references/tutorials/scripting/singletons_autoload.rst`** |
| Scene tree, changing scenes | **`references/tutorials/scripting/scene_tree.rst`**, **`references/tutorials/scripting/change_scenes_manually.rst`** |
| `_process` vs `_physics_process` | **`references/tutorials/scripting/idle_and_physics_processing.rst`** |
| Groups, scene unique nodes (`%Name`) | **`references/tutorials/scripting/groups.rst`**, **`references/tutorials/scripting/scene_unique_nodes.rst`** |
| Resources | **`references/tutorials/scripting/resources.rst`** |
| Pausing | **`references/tutorials/scripting/pausing_games.rst`** |
| Debugger, profiler, logging | **`references/tutorials/scripting/debug/`** |
| Best practices (scene organization, autoloads vs nodes) | **`references/tutorials/best_practices/`** |

### Networking and Multiplayer

| Topic | File |
|-------|------|
| High-level multiplayer (ENet, RPCs, authority, lobby) | **`references/tutorials/networking/high_level_multiplayer.rst`** |
| WebSocket | **`references/tutorials/networking/websocket.rst`** |
| WebRTC | **`references/tutorials/networking/webrtc.rst`** |
| HTTP requests | **`references/tutorials/networking/http_request_class.rst`**, **`references/tutorials/networking/http_client_class.rst`** |
| TLS certificates | **`references/tutorials/networking/ssl_certificates.rst`** |
| Dedicated server export | **`references/tutorials/export/exporting_for_dedicated_servers.rst`** |
| MultiplayerSpawner, MultiplayerSynchronizer, ENetMultiplayerPeer | Class reference only: see Live Fetching |

### Export and Platforms

| Topic | File |
|-------|------|
| Export basics, presets | **`references/tutorials/export/exporting_projects.rst`** |
| Feature tags | **`references/tutorials/export/feature_tags.rst`** |
| Android export | **`references/tutorials/export/exporting_for_android.rst`**, **`references/tutorials/export/android_gradle_build.rst`** |
| Android plugins, in-app purchases, crashes | **`references/tutorials/platform/android/`** |
| iOS export | **`references/tutorials/export/exporting_for_ios.rst`** |
| iOS plugins | **`references/tutorials/platform/ios/`** |
| Web export | **`references/tutorials/export/exporting_for_web.rst`**, **`references/tutorials/platform/web/`** |
| Windows, macOS, Linux export | **`references/tutorials/export/exporting_for_windows.rst`**, **`references/tutorials/export/exporting_for_macos.rst`**, **`references/tutorials/export/exporting_for_linux.rst`** |
| One-click deploy to a device | **`references/tutorials/export/one-click_deploy.rst`** |
| PCK files, DLC, patches | **`references/tutorials/export/exporting_pcks.rst`** |
| Command line (export, headless, `--script`) | **`references/tutorials/editor/command_line_tutorial.rst`** |

### 2D

| Topic | File |
|-------|------|
| 2D overview, transforms, movement, canvas layers | **`references/tutorials/2d/`** |
| TileMaps and TileSets | **`references/tutorials/2d/using_tilemaps.rst`**, **`references/tutorials/2d/using_tilesets.rst`** |
| Sprite animation | **`references/tutorials/2d/2d_sprite_animation.rst`** |
| 2D particles | **`references/tutorials/2d/particle_systems_2d.rst`** |
| 2D lights and shadows | **`references/tutorials/2d/2d_lights_and_shadows.rst`** |

### 3D

| Topic | File |
|-------|------|
| 3D overview, transforms, materials, lights, environment | **`references/tutorials/3d/`** |
| Global illumination | **`references/tutorials/3d/global_illumination/`** |
| 3D particles | **`references/tutorials/3d/particles/`** |
| Procedural geometry | **`references/tutorials/3d/procedural_geometry/`** |

### Physics

| Topic | File |
|-------|------|
| Physics introduction, body types, layers and masks | **`references/tutorials/physics/physics_introduction.rst`** |
| CharacterBody2D | **`references/tutorials/physics/using_character_body_2d.rst`** |
| RigidBody | **`references/tutorials/physics/rigid_body.rst`** |
| Ray casting | **`references/tutorials/physics/ray-casting.rst`** |
| Jolt physics | **`references/tutorials/physics/using_jolt_physics.rst`** |
| Physics interpolation | **`references/tutorials/physics/interpolation/`** |
| Physics troubleshooting | **`references/tutorials/physics/troubleshooting_physics_issues.rst`** |

### Other Topics

| Topic | File |
|-------|------|
| Input (InputEvent, actions, gamepads, touch, mouse) | **`references/tutorials/inputs/`** |
| UI (Control, containers, anchors, themes) | **`references/tutorials/ui/`** |
| Multiple resolutions, viewports, renderers | **`references/tutorials/rendering/`** |
| Animation, AnimationTree | **`references/tutorials/animation/`** |
| Audio | **`references/tutorials/audio/`** |
| Shaders and the shading language | **`references/tutorials/shaders/`**, **`references/tutorials/shaders/shader_reference/`** |
| Navigation and pathfinding | **`references/tutorials/navigation/`** |
| Saving games | **`references/tutorials/io/saving_games.rst`** |
| File paths (`res://`, `user://`) | **`references/tutorials/io/data_paths.rst`** |
| Background loading | **`references/tutorials/io/background_loading.rst`** |
| Localization | **`references/tutorials/i18n/`** |
| Importing assets (3D scenes, images, audio) | **`references/tutorials/assets_pipeline/`** |
| Performance and optimization | **`references/tutorials/performance/`** |
| Threads | **`references/tutorials/performance/using_multiple_threads.rst`**, **`references/tutorials/performance/thread_safe_apis.rst`** |
| Math (vectors, transforms, interpolation) | **`references/tutorials/math/`** |
| Editor plugins, `@tool` scripts | **`references/tutorials/plugins/`** |
| Editor (project settings, external editor, Android editor) | **`references/tutorials/editor/`** |
| XR (OpenXR, AR, VR) | **`references/tutorials/xr/`** |
| Upgrading between Godot versions | **`references/tutorials/migrating/`** |

### About

| Topic | File |
|-------|------|
| Feature list | **`references/about/list_of_features.rst`** |
| System requirements | **`references/about/system_requirements.rst`** |
| Release and support policy | **`references/about/release_policy.rst`** |
| Licenses to credit in a shipped game | **`references/about/complying_with_licenses.rst`** |
| FAQ | **`references/about/faq.rst`** |

## Live Fetching

`<branch>` is the `branch` value in `references/.docs-version`, or the user's Godot minor version (for example `4.6`).

Class reference (every class, method, property, signal), not stored in this skill. Lowercase the class name:

```
https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/classes/class_<name>.rst
```

Examples:
- `https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/classes/class_characterbody2d.rst`
- `https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/classes/class_multiplayerspawner.rst`
- `https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/classes/class_multiplayersynchronizer.rst`
- `https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/classes/class_enetmultiplayerpeer.rst`

Engine internals (compiling the engine, custom export templates, contributing), also not stored here:

```
https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/engine_details/development/compiling/index.rst
https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/engine_details/development/compiling/compiling_for_android.rst
```

Any page in `references/` can be refreshed from `https://raw.githubusercontent.com/godotengine/godot-docs/<branch>/<same path>.rst`. The `.. source:` header at the top of each reference file gives the rendered page URL.

## Quick Reference (Godot 4)

### GDScript basics

```gdscript
extends CharacterBody2D

signal health_changed(old_value, new_value)

@export var speed: float = 200.0
@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
    health_changed.connect(_on_health_changed)

func _physics_process(delta: float) -> void:
    var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    velocity = direction * speed
    move_and_slide()

func _on_health_changed(old_value: int, new_value: int) -> void:
    await get_tree().create_timer(0.5).timeout
    sprite.modulate = Color.RED if new_value < old_value else Color.WHITE
```

### Godot 3 to Godot 4

| Godot 3 | Godot 4 |
|---------|---------|
| `export var x` | `@export var x` |
| `onready var x` | `@onready var x` |
| `yield(obj, "signal")` | `await obj.signal` |
| `connect("sig", self, "_method")` | `sig.connect(_method)` |
| `emit_signal("sig", arg)` | `sig.emit(arg)` |
| `scene.instance()` | `scene.instantiate()` |
| `KinematicBody2D`, `KinematicBody` | `CharacterBody2D`, `CharacterBody3D` |
| `Spatial` | `Node3D` |
| `move_and_slide(velocity)` | set `velocity`, then call `move_and_slide()` |

### High-level multiplayer

```gdscript
const PORT = 7000
const MAX_CLIENTS = 16

func host() -> void:
    var peer := ENetMultiplayerPeer.new()
    peer.create_server(PORT, MAX_CLIENTS)
    multiplayer.multiplayer_peer = peer

func join(address: String) -> void:
    var peer := ENetMultiplayerPeer.new()
    peer.create_client(address, PORT)
    multiplayer.multiplayer_peer = peer

@rpc("any_peer", "call_local", "reliable")
func send_chat(text: String) -> void:
    print(multiplayer.get_remote_sender_id(), ": ", text)
```

- Call an RPC on every peer with `send_chat.rpc("hi")`, or on one peer with `send_chat.rpc_id(1, "hi")`.
- The server's peer ID is always `1`.
- `@rpc` alone means `@rpc("authority", "call_remote", "reliable", 0)`.
- An RPC must exist with the same `@rpc` declaration at the same node path on both the server and the client, or the RPC checksum fails.

### Export from the command line

```sh
godot --headless --path . --export-release "Android" build/game.apk
godot --headless --path . --export-debug "Android" build/game-debug.apk
```

- The preset name must match one in `export_presets.cfg`.
- Android needs OpenJDK and the Android SDK; exact versions are in `references/tutorials/export/exporting_for_android.rst`.
- iOS can only be exported from macOS with Xcode installed.
