# Protocol: Burnout 0.9
### FFB Wheel Control

Wheel control, force feedback, camera tools and adjustable mirrors in one standalone plugin.

[Download Protocol-Burnout-0.9.zip](https://github.com/fbxx0/Protocol-Burnout/releases/tag/0.9).

![Protocol: Burnout interface](https://github.com/fbxx0/Protocol-Burnout/releases/download/0.9/Preview.png)

## Features

- DirectInput wheels, pedals, shifters and button boxes, with separate device assignments and axis inversion.
- Manual H-pattern, sequential and realistic PRND automatic transmission.
- Eco, Comfort, Standard, Sport and Drift profiles, plus adjustable throttle response and Custom tuning.
- Independent steering weight and road feel, with five levels and advanced FFB settings.
- Integrated head tracking, camera positioning, drift camera and Lock to Horizon.
- Integrated mirror angle and rotation adjustment, saved automatically for each vehicle model.
- Digital HUD with optional speed, gear and light indicators, selectable colors, independent HUD size and adjustable background transparency.
- Controller navigation, configurable menu keyboard shortcut, three user tuning slots and live input diagnostics.

## Installation and updates

1. Close the game and launcher. Back up your existing mod DLL and settings.
2. Copy **ProtocolBurnout.dll** into your launcher's **mods** folder, replacing the previous Protocol Burnout DLL.
3. Keep your existing INI files and vehicle profiles. The plugin creates default settings on a new installation.
4. Disable separate Camera Tools and Better Car Mirrors DLLs in the active mods folder; their features are integrated here.
5. Start the game and open the menu with **F9** or **RB/R1 + D-pad Down**.

This release uses manual installation. There is no installer and no fixed installation path.
VISE and a companion bridge application are not required.

## First setup

Open **Controls**, assign your steering device/axis and then the pedals and buttons you use. Each axis has an Invert option. Other assignments are optional. **Enable configured controls** is at the bottom of Controls. Change the menu keyboard shortcut there if necessary.

Choose the gearbox in **Transmission**. PRND uses held P/R/D positions; no active position means Neutral. Configure engine-start and clutch options to suit your setup.

**Recommended GTA Steering Sensitivity: 4.** The mod does not change this game setting automatically.

## Controls

- Up/Down or D-pad: select; Enter/A: confirm; Left/Right: adjust; Esc/B: back.
- Tab or LB/RB: change tabs where available.
- Camera Position: D-pad changes height and forward/back position; X/Y changes pitch. Hold Menu/Options to navigate the list.
- Mirror adjustment: D-pad changes vertical/horizontal angle; X/Y changes rotation; LB/RB changes mirror; B returns.

## Interface and HUD

The **Interface** category contains HUD, Parking, Blind spot and Interface tabs. Defaults are Pink, Small and 0% HUD background transparency, with status notifications on. Speed, gear and light indicators can be enabled independently. HUD positions are Bottom right, Bottom center and Custom X/Y. Menu size and position are separate from HUD settings.

HUD day/night offers Automatic, Day and Night. Automatic follows game time (Day 06:00-19:59). Both themes have a separate LCD readout area; the active speed unit is highlighted. Mode notices use the same readout area without resizing the HUD. Engine-off readouts and units are dimmed. Rev-limit gear flashing and a synchronized frame warning are configurable. Menu background transparency stays at 10%; neither menu nor HUD uses background blur.

Parking sensors show nearby obstacles around the HUD at low speed, with optional distance-dependent audio. Top = front, bottom = rear, including the corners. The silent blind-spot monitor can warn on the HUD edges or lower screen corners. Both features can be disabled separately.

## Profiles, input and settings transfer

Steering / Basic offers Eco, Comfort, Standard, Sport, Drift and Custom. Five-level controls cover throttle response, steering weight, high-speed resistance, road feel and vibration smoothing. The diagram reflects the selected settings. Custom tuning is remembered when switching to another profile.

Controls / Axes includes live clutch, brake, throttle, steering and controller-button feedback. Use Presets / Import / Export to transfer settings. Select which groups to import; device and button bindings are excluded by default. Camera and mirror profile imports take effect after restarting the game. Existing settings are backed up before import.

Mirrors can optionally tilt downward in reverse and return to the saved position. New vehicle models receive initial mirror angles; existing vehicle profiles are retained. Camera / Quick includes an optional cockpit driver-visibility setting.

## Compatibility

Targets **game build 1.0.2.1, Windows x64**. Developed and locally tested with Vodka Continued, Tequila and MOZA hardware. Support includes the audited native renderer variant of build 1.0.2.1. TrackIR tracking has been confirmed in the integrated camera workflow. Other launchers require a compatible in-process DLL loader; universal launcher or hardware compatibility is not claimed. FFB depends on the device and driver.

The interface and day/night screenshots were captured in-game. Parking and blind-spot option previews are produced by the actual UI renderer.

## Credits and support

This modification would not have been possible without **Wheel Bridge by maruyamajin** and **GTA6-Wheel by kipavy**. Thank you to both authors for the foundations that made Protocol: Burnout possible.

See LICENSE and THIRD-PARTY-NOTICES.md for component credits and licenses. Download **Protocol-Burnout-0.9-Source.zip** from Releases for the corresponding source. GitHub’s automatic source archives reflect the repository tree and are not the complete release source package.

If you enjoy the mod, you can support FBX: https://buymeacoffee.com/fbxx

## Screenshots

![Daytime HUD](https://github.com/fbxx0/Protocol-Burnout/releases/download/0.9/HUD-Day.png)

![Nighttime HUD](https://github.com/fbxx0/Protocol-Burnout/releases/download/0.9/HUD-Night.png)

![Parking options](https://github.com/fbxx0/Protocol-Burnout/releases/download/0.9/Parking-Options.png)

![Blind-spot options](https://github.com/fbxx0/Protocol-Burnout/releases/download/0.9/Blind-Spot-Options.png)
