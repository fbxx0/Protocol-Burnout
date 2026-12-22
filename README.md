# Protocol: Burnout - FFB Wheel Control 0.6

A wheel-control plugin for GTA VI running through Vodka. It combines the
WheelBridge steering/tyre model with configurable controllers, MOZA Stalks,
manual/sequential shifting and a realistic PRND automatic. No companion app or
VISE dependency is required. Engine offsets target game build 1.0.2.1.

## Acknowledgements

This modification would not have been possible without **Wheel Bridge by maruyamajin** and **GTA6-Wheel by kipavy**. Thank you to both authors for the foundations that made Protocol: Burnout possible.

## Installation

1. Close the game and Vodka.
2. Extract the package and run Install.cmd. The default destination is
   E:\vodka-win64. For another installation, run:
   powershell -ExecutionPolicy Bypass -File .\Install.ps1 -VodkaDir "YOUR VODKA FOLDER"
3. Launch through Vodka. Menu: F9 or RB/R1 + D-pad Down on a gamepad.

The installer backs up the old module and complete settings. Existing bindings,
calibration and force settings are preserved. Avoid loading another wheel-control
plugin alongside this one. Rollback.ps1 -BackupDir "BACKUP FOLDER" restores the
previous installation; backups are under Vodka's FBX-backups folder.

## First-time setup

A new installation has NO preassigned devices, axes, gears or accessory buttons.
The assignment page opens automatically on first focus. Steering and force output
remain disabled until you finish setup. F9 and gamepad menu navigation work before
hardware assignment; those are the built-in menu shortcuts.

1. Assign Steering, Throttle and Brake; assign Clutch/Handbrake if used. Every axis
   has its own Invert row. Release pedals before capture, then press fully and hold
   briefly. Assign Steering first when choosing your main wheel/joystick.
2. Open Transmission controls and assign the controls for your gearbox. In the
   main Transmission tab choose Automatic, Sequential or H-pattern as appropriate.
   PRND uses held P/R/D contacts; no held contact is N. Sequential needs both
   paddles; H-pattern needs gear positions. Assign only the optional functions you use.
3. Return to Controls & devices and switch Enable configured controls to On.
   The option remains blocked until steering, throttle/brake and the selected
   gearbox's required controls have been assigned.

Standard DirectInput controllers can supply controls: wheels, pedals, joysticks,
shifters and button boxes. Each function can remember a separate device instance,
including identical products. Up to 8 axes, 128 buttons and 4 POV hats are read.
FFB depends on the device and driver. Unknown hardware has not all been physically
verified. New setups do not automatically forward a wheel POV into game actions.

## A simpler menu

Use arrows/D-pad, Enter/A to open or accept, Left/Right to adjust, and Esc/B to go
back. [+] opens a group; [-] closes it. One group expands at a time; groups fold
when the menu closes. Help appears only for the selected row. Game navigation
buttons are masked while the menu is open.

Force feedback basics:
- Overall FFB strength: the master force limit.
- Steering weight: 1 - Light / 2 - Moderate / 3 - Heavy / 4 - Strong / 5 - Maximum.
- Road & suspension feel: Light / Moderate / Heavy / Strong / Maximum.

Light gives softer, smoother bumps; Maximum gives the most road detail. The five
levels change road-effect amplitude and smoothing, independently of steering
weight. They change what you feel at the wheel, not the car's physical suspension.
Moderate is the new-install road default. The release tuning matches FBX's saved
configuration; new users must assign their own devices, axes and buttons. Advanced road tuning selects Custom while
retaining the profile's values. Advanced steering forces, Advanced vehicle effects and Advanced road effects
hold the detailed controls. Steering, Transmission, Driving assists, HUD & Display
and Controls & devices also fold their less common settings into advanced groups.

Assign controls keeps the main axes visible and groups the rest under:
Transmission controls; Driving controls; Lights & indicators; Vehicle accessories;
Mod controls. Windows, roof and engine use one toggle button each.
Restore tab defaults affects only the current tab and preserves assignments.

## HUD & Display

Background transparency: 0% solid black to 100% clear, in 10-percentage-point steps.
Text stays visible. Interface size: Small, Medium (+20%, default), Large (+40%).
Transparency applies only to the status HUD; the plugin menu stays opaque black.
Size applies to the menu and HUD. Camera Tools follows the same size preference.
Both panels start 40 px from the upper-left corner and measure 570 x 680 px at
1080p with Small selected. Long Protocol lists scroll within the fixed panel.
Always show speed is optional; choose km/h or mph and whether the gear is shown.
Temporary mode notices show only the setting that changed.

The master FFB level is saved independently: steering-weight presets never change
road, suspension, impact, engine or shift-effect strengths. All wheel haptic
settings, including gear changes and engine stalls, are under Force feedback.
Assign Controls > Mod controls > Road & suspension: next level to cycle the five
road presets from a controller button (unassigned by default). Changing the level
briefly displays only the new road profile.

## Braking and manual coasting

On the supported game build, brake input uses guarded, frame-scoped native brake
commands instead of the former low-speed handbrake workaround. Partial braking
is eased smoothly near a stop; a full pedal still requests full braking. Neutral
and an open clutch bypass the native wheel-brake torque pass while neither
brake nor handbrake is requested. Real braking resumes immediately on pedal input. This does not change engine throttle, vehicle velocity, gravity
or physical brake input. The bypass is independent of the Freewheel option.
Freewheel is restricted to
an engaged gear. Hill rolling and stopping behavior require a live driving check.

## Launch, windows and engine

Smooth manual launch (Advanced clutch & gearbox) softens clutch engagement in
first/reverse below 12 km/h; pressing the clutch still disconnects immediately.
The window toggle sends individual open/close commands for the four standard
side-window slots; unsupported or broken windows depend on the vehicle.
The release defaults use button-only engine start: assign Engine: start / stop
before driving. Engine buttons consult the actual running/cranking state and send an explicit
start request. PRND N/P can start with throttle. Engine start: button only disables
throttle-start, including the manual-stall restart shortcut. These corrections
require an in-game check on the affected vehicles.

## Validation and support

The release includes source code, GPL licence/notices and native-renderer previews.
Previews show actual UI rendering over reference backgrounds, not in-game captures.
Automated validation covers configuration, folded navigation, input assignment,
FFB continuity and rendering at 720p/1080p with all size/alpha choices. The prior
FFB-continuity correction was confirmed by the user; new menu behavior and signal
synchronization still need a live drive with this binary.

If you enjoy the mod, you can support FBX: https://buymeacoffee.com/fbxx

GPL-3.0-or-later. Based on gta6-wheel by kipavy and WheelBridge 0.8.0-beta by
maruyamajin, with modifications by FBX. See LICENSE and NOTICE-WHEELBRIDGE.md.
