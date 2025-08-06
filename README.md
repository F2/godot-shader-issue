When enabling Shader A first (the overlay), it works fine:

![Screenshot of when the overlay is enabled first](./enable-shader-a-first.jpg)

When enabling Shader B first (the explosion), the overlay doesn't work:

![Screenshot of when the explosion is enabled first](./enable-shader-b-first.jpg)

If you enable the overlay first, it will work for the remainder of the runtime, regardless of how much you toggle each shader.

If you enable the explosion first, the overlay will not work for the remainder of the runtime, regardless of how much you toggle each shader. Even restarting the scene does not make it work. You must restart the game completely.

The issue is only present in the Compatibility Renderer.

The issue has been confirmed in both Godot 4.4.1 and 4.5.beta5.

Shaders used:

- https://godotshaders.com/shader/3d-explosion-vfx/
- https://godotshaders.com/shader/screen-space-canvas-monotone-halftone/
