# Changelog

## v3.5.1.0

This release upgrades the bundled GLFW from 3.4 to
[3.5.1](https://github.com/glfw/glfw/releases/tag/3.5.1). (There was no proper
3.5.0 release; 3.5.1 is the first 3.5 version.) It also fixes several
long-standing bugs in the Nim wrapper.

### Upgrading from v3.4.0.x

Most programs should compile without changes. Check these points:

- **Framebuffer `bits` are now respected.** All six values in the window config
  used to be set to the red one, so asking for a 24-bit depth buffer requested
  8 bits. You will now get what you ask for.

- **Colours may look different on macOS.** Windows now use the sRGB colour
  space, so colours are no longer too dark and oversaturated on wide-gamut
  displays. If you compensated for this in your program, remove the workaround.

- **`iconified = true` in the window config now works.**

- These changed in incompatible ways, but none of them worked before:
  - `getJoystickButtons` yields `bool` values, and `joystickHats` yields a set
    of `JoystickHat` directions.
  - `gammaRamp` returns the ramp by value, without the `size` field.
    `GammaRampPtr` is gone.
  - The `anyPosition` window property is gone. Use `positionX` and `positionY`
    in the window config.
  - `openglVersion` is gone from `OpenglEsWindowConfig`. Use `version`.

- If you use `glfw/wrapper` directly:
  - Some callback types now use enums instead of `int32`, so you need to change
    the signature of your callbacks:
    - `Keyfun`: the key is a `Key` and the action is a `KeyAction`.
    - `Mousebuttonfun`: the action is a `KeyAction`. The button is still an
      `int32`, as it can be above 8.
    - `Monitorfun`: the event is a `MonitorConnection`.
    - `Joystickfun`: the joystick is a `Joystick` and the event is a
      `MonitorConnection`.
  - `getMonitors` returns `ptr Monitor` (the first item of an array) instead of
    `Monitor`. Casting the result still works.

- GLFW 3.5 no longer supports Windows XP and Vista, OS X 10.10 and older, and
  the original MinGW. MinGW-w64 still works.

- If you link GLFW statically on macOS with your own build setup, you also need
  the `QuartzCore` framework. With `-d:glfwStaticLib`, this is automatic.

### New features

- `unlimitedMouseButtons` window property and `mouseButtonRawCb` callback for
  mice with more than 8 buttons. `mouseButtonCb` keeps reporting the first 8.
- `positionX` and `positionY` in the window config set the initial position.
- `getPlatform` and `platformSupported`.
- New `glfw/native` module with bindings for GLFW's native access functions,
  including `getEGLConfig` and `getGLXFBConfig`, which are new in GLFW 3.5.
- `getHandle` also works on monitors.
- `glfw` now re-exports `std/options` and `Rune`.

### Bug fixes

- `videoMode`, `videoModes` and `gammaRamp` returned garbage.
- OpenGL ES windows could not be created.
- Creating a window left a GLFW error behind that a later call could raise.
- Pressing a mouse button above 8 could crash the program.
- Setting `icons` to an empty array crashed. It now restores the default icon.
- The fields of `GamepadState` were not accessible.
- `setJoystickUserPointer` had the wrong argument type.
- Some joystick and gamepad axis names were wrong.
- The callback set with `setJoystickCb` always got `connected = true`, even when
  a joystick was disconnected.
- The procs in `glfw/wrapper` now accept the matching enums directly, so
  `initHint(ihJoystickHatButtons, 0)` or `getKey(window, keyA)` no longer needs
  an explicit conversion. Passing raw `int32` values still works.
  ([#14](https://github.com/johnnovak/nim-glfw/issues/14))
- Fixed a compilation error with Nim 2.2.12 and later (thanks to
  [dinau](https://github.com/dinau)).

### GLFW fixes

GLFW 3.5 itself fixes many bugs, mostly on Wayland and X11. On macOS, the
Cmd+Period, Ctrl+Tab and Ctrl+Esc key events are now reported. See the
[full list](https://github.com/glfw/glfw/blob/3.5.1/README.md#changelog-since-34).

### Known issues

- Static linking with `-d:wayland` does not work, because the generated Wayland
  protocol headers are not bundled. Link dynamically instead.
