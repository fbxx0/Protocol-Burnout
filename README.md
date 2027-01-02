# DriVIng - Realistic Vehicle Control

![DriVIng logo](https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/84919cacd2183a6e8079133160ba311fe45a0820/logo.png)

**Protocol: Burnout is now DriVIng.** Version 1.0 introduces our new identity, revised vehicle controls and expanded driving assists.

[Download the public release](https://github.com/fbxx0/DriVIng-Realistic-Vehicle-Control/releases/latest) · [Support development](https://buymeacoffee.com/fbxx)

## Vehicle radar

<img src="https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/main/radar.png" alt="Vehicle radar" width="300">

A compact view of nearby vehicles, with your vehicle highlighted and proximity colours for surrounding traffic. Choose a detection range from 2 to 7 metres, adjust size, position and transparency, and let the radar fade away when the area is clear.

## Parking assistance

<img src="https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/main/parking-sensors.png" alt="Parking assistance" width="600">

Distance warnings around the HUD help with close manoeuvres. This preview shows a red warning at the front and left side. Detection sensitivity and parking sound are adjustable.

## Blind-spot monitoring

<img src="https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/main/blind-spot.png" alt="Blind-spot monitoring" width="360">

A subtle warning glow at the screen corners alerts you to nearby traffic beside your vehicle. Adjust sensitivity and choose the warning placement. Parking sensors, radar and blind-spot detection treat a connected trailer as part of your vehicle.

## Digital HUD

**Day mode**

<img src="https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/main/hud-day.png" alt="Day-mode HUD" width="600">

**Night mode**

<img src="https://raw.githubusercontent.com/fbxx0/DriVIng-Realistic-Vehicle-Control/main/hud.png" alt="Night-mode HUD" width="600">

A clearer day/night display with speed, gear and optional indicators for lights, engine condition, parking brake and neon lights. Adjust its appearance and position independently of the menu. Rev-limiter gear flashing and frame warning can be synchronised.

## Redesigned interface

![Driving Basic settings](interface.png)

A new logo, clearer navigation and a five-axis driving diagram. Vehicle-specific Default and saved Custom handling stay separate from Eco, Normal and Sport gearbox modes. English, German, Polish, Italian, Spanish and Czech are available.

## More improvements in 1.0

- Revised force feedback: steering resistance, self-alignment, throttle-load feedback, ABS feedback and adjustable road impacts.
- Improved manual clutch operation and rev-matched clutchless shifting; revised automatic shifting and kickdown.
- Truck retarder simulation: hold to activate, with five stages, strength adjustment and independent decrease/increase controller assignments. Uses wheel-brake pressure to imitate retarder behaviour.
- Native first-person view/FOV controls and separately configurable left, right and rear look controls, with live angle previews.
- Vehicle-specific mirror settings, initial alignment for unconfigured vehicles and optional reverse tilt.
- Optional civilian traffic adjustments, queue patience, horns and ambient dialogue controls. Traffic intervention is disabled by default.
- Dedicated aircraft axes/buttons, including independent rudder pedal assignments and two-axis DirectInput FFB.
- Named preset slots and selective settings import/export, allowing controller bindings to be excluded.
- Yellow dots mark new options and disappear after the first actual use/change in the public edition.

*Images are UI illustrations, not in-game captures. Developer-only tuning is excluded from the public menu.*

## Install or update

1. Close the game and back up your existing mod DLL and settings.
2. Copy `ProtocolBurnout.dll` from the public ZIP into your compatible loader’s active `mods` directory, replacing the previous Protocol Burnout / DriVIng DLL. Do not load duplicate copies. The filename remains compatible; the product is now DriVIng.
3. Keep your existing INI files, calibration, bindings, camera/mirror profiles and presets. Explicit saved values override release defaults. The hardware-neutral Fresh-install-defaults INI is for a clean setup, not for overwriting your working configuration.
4. Disable separate Camera Tools and Better Car Mirrors plugins where they duplicate integrated features.
5. Open the menu with **F11**, or your existing assigned shortcut. Fresh controller shortcut: **RB/R1 + D-pad Down**. Assign your wheel, pedals, shifter and buttons in Controls, then enable configured controls. No companion bridge application or VISE runtime is required.

## Menu controls

Arrows / D-pad navigate; Left/Right adjust; Enter/A confirms; Esc/B returns; Tab or LB/RB changes tabs. Tap Y to reset the selected parameter; hold Y to request a confirmed tab reset. Camera and mirror controls are shown in their footer.

## Compatibility and validation

Windows x64, audited game build 1.0.2.1, with a compatible in-process DLL loader. Tequila/Vodka were used during development; compatibility with every launcher or device is not claimed. MOZA AB6/AB9-specific aircraft validation remains pending; no tested SDK integration is claimed.

The public edition hides Developer pages and their search results. The latest approved driving, FFB and clutch calibration becomes the release default; explicit existing settings still win. Personal hardware identifiers, calibration, bindings and per-vehicle camera/mirror profiles are not distributed. See the release package’s VALIDATION.md for tests and limitations. The newly compiled public binary has not received a new live driving test.

## Source and credits

GPL-3.0-or-later. Download the matching **DriVIng-1.0-source.zip** release asset for the corresponding complete source, frozen defaults and build instructions. GitHub’s automatically generated Source code archives contain only this presentation repository.

This modification would not have been possible without **Wheel Bridge by maruyamajin** and **GTA6-Wheel by kipavy**. Thank you to both authors for the foundations. See [LICENSE](LICENSE), [NOTICE-WHEELBRIDGE.md](NOTICE-WHEELBRIDGE.md) and the additional notices bundled with the source.
