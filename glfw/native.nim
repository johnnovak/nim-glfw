# Bindings for GLFW's native access functions (`glfw3native.h`).
#
# These take the raw GLFW handles; use `getHandle` to get them from a `Window`
# or `Monitor` of the main `glfw` module:
#
#   import glfw
#   import glfw/native
#
#   let nsWindow = getCocoaWindow(win.getHandle)
#
# Platform types are declared as plain pointers and integers, so no platform
# headers or extra packages are needed.

import ./wrapper

when defined(glfwJustCdecl) or defined(glfwStaticLib):
  {.pragma: glfwImport.}
else:
  {.pragma: glfwImport, dynlib: GlfwDll.}

# A static build on Linux only contains one of the two backends
const
  IsUnix     = not defined(windows) and not defined(macosx)
  HasX11     = IsUnix and not (defined(glfwStaticLib) and defined(wayland))
  HasWayland = IsUnix and (not defined(glfwStaticLib) or defined(wayland))

when defined(windows):
  proc getWin32Adapter*(monitor: Monitor): cstring {.
    glfwImport, cdecl, importc: "glfwGetWin32Adapter".}

  proc getWin32Monitor*(monitor: Monitor): cstring {.
    glfwImport, cdecl, importc: "glfwGetWin32Monitor".}

  proc getWin32Window*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetWin32Window".}

  proc getWGLContext*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetWGLContext".}

when defined(macosx):
  proc getCocoaMonitor*(monitor: Monitor): uint32 {.
    glfwImport, cdecl, importc: "glfwGetCocoaMonitor".}

  proc getCocoaWindow*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetCocoaWindow".}

  proc getCocoaView*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetCocoaView".}

  proc getNSGLContext*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetNSGLContext".}

when HasX11:
  proc getX11Display*(): pointer {.
    glfwImport, cdecl, importc: "glfwGetX11Display".}

  proc getX11Adapter*(monitor: Monitor): culong {.
    glfwImport, cdecl, importc: "glfwGetX11Adapter".}

  proc getX11Monitor*(monitor: Monitor): culong {.
    glfwImport, cdecl, importc: "glfwGetX11Monitor".}

  proc getX11Window*(window: Window): culong {.
    glfwImport, cdecl, importc: "glfwGetX11Window".}

  proc setX11SelectionString*(str: cstring) {.
    glfwImport, cdecl, importc: "glfwSetX11SelectionString".}

  proc getX11SelectionString*(): cstring {.
    glfwImport, cdecl, importc: "glfwGetX11SelectionString".}

  proc getGLXContext*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetGLXContext".}

  proc getGLXWindow*(window: Window): culong {.
    glfwImport, cdecl, importc: "glfwGetGLXWindow".}

  proc getGLXFBConfig*(window: Window, config: ptr pointer): int32 {.
    glfwImport, cdecl, importc: "glfwGetGLXFBConfig".}

when HasWayland:
  proc getWaylandDisplay*(): pointer {.
    glfwImport, cdecl, importc: "glfwGetWaylandDisplay".}

  proc getWaylandMonitor*(monitor: Monitor): pointer {.
    glfwImport, cdecl, importc: "glfwGetWaylandMonitor".}

  proc getWaylandWindow*(window: Window): pointer {.
    glfwImport, cdecl, importc: "glfwGetWaylandWindow".}

proc getEGLDisplay*(): pointer {.
  glfwImport, cdecl, importc: "glfwGetEGLDisplay".}

proc getEGLContext*(window: Window): pointer {.
  glfwImport, cdecl, importc: "glfwGetEGLContext".}

proc getEGLSurface*(window: Window): pointer {.
  glfwImport, cdecl, importc: "glfwGetEGLSurface".}

proc getEGLConfig*(window: Window, config: ptr pointer): int32 {.
  glfwImport, cdecl, importc: "glfwGetEGLConfig".}

proc getOSMesaColorBuffer*(window: Window; width, height, format: ptr int32,
                           buffer: ptr pointer): int32 {.
  glfwImport, cdecl, importc: "glfwGetOSMesaColorBuffer".}

proc getOSMesaDepthBuffer*(window: Window;
                           width, height, bytesPerValue: ptr int32,
                           buffer: ptr pointer): int32 {.
  glfwImport, cdecl, importc: "glfwGetOSMesaDepthBuffer".}

proc getOSMesaContext*(window: Window): pointer {.
  glfwImport, cdecl, importc: "glfwGetOSMesaContext".}
