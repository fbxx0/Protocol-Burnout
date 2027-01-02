# DriVIng 1.1 — Realistic Vehicle Control

- **Experimental Eaton Fuller 13- and 18-speed transmissions:** range and splitter controls, configurable L/H shift activation and dedicated HUD gear labels. This option is experimental and may require vehicle-specific adjustment.
- **Wheel / device detection test:** identify an input source by moving a wheel or axis, pressing a pedal, button or POV. Read the device identity and reported FFB support, then assign its controls without restarting. The test itself does not change assignments.
- **Broader Logitech, Thrustmaster, MOZA and Fanatec detection:** expanded USB identity/mode catalog and improved input-only fallback. Standard DirectInput support remains available for devices outside the catalog.
- **FFB compatibility improvements:** retain constant-force support when a driver refuses condition or periodic effects; attempt shared input access if exclusive FFB access is refused.
- **Automatic native-hook compatibility checks:** recognise audited variants, retry compatibility checks after changes, and display status with an optional native-only policy.
- **Updated simulated truck retarder:** hold/toggle activation, dedicated Off/Weak/Medium/Strong assignments, a HUD indicator and improved low-speed operation. It imitates retardation through wheel braking.
- **Steering-column adjustment:** height, reach and tilt for supported vehicle skeletons, with cockpit character hiding while a custom column position is active.
- **Lighting and HUD fixes:** indicator recovery after leaving the menu, improved neon availability/status, and N/R indication when selecting neutral or reverse with automatic paddles.
- **Author page:** links to the project and GitHub Issues for bug/device reports, plus diagnostic report export.
- Release defaults refreshed from the latest saved driving/FFB/clutch calibration. Existing user settings and bindings remain authoritative.

Device identification does not certify full hardware compatibility. Force feedback requires a working compatible Windows driver. Experimental options and other launcher/hardware combinations still require live validation.

---

# DriVIng 1.0

- New DriVIng branding and a reorganised, upright interface with fixed layout, scrollbars, tab counters and configurable menu placement.
- Yellow dots identify newly introduced options independently of changed values; public dots clear after one actual use/change.
- FFB offers eight focused controls with calibrated defaults.
- Updated manual clutch-pressure control and first-gear idle take-up; H-pattern selections beyond the installed gear count show a dash.
- Eco / Normal / Sport gearbox policies separated from vehicle handling profiles; automatic profile selection and per-vehicle Custom handling remain available.
- Simulated truck retarder: hold activation, stages 1–5, strength and independent decrease/increase bindings.
- Expanded HUD, native camera/look controls, proximity radar, traffic options, aircraft controls and selective preset transfer.
- Default driving/FFB/clutch parameters frozen from the latest approved calibration. Existing user overrides and hardware assignments are preserved on update.

This package is prepared for manual installation.

