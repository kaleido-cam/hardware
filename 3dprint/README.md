# Drive shaft

The "drive-shaft.scad" file is sticked onto the stepper motor. It holds the kaleidoscope into place.

Possible future improvements:
- Better fit for the drive shaft. It wobbles a bit.
- Change the design to let more light in

Use OpenSCAD to convert the models into STL files, then use a slicer to generate gcode from the STL.


# Motor mount

"motormount.scad" helps with screwing the stepper motor to the underlying board. It is designed to hold
a motor with a Nema-17 mount in place.

Use OpenSCAD to convert the models into STL files, then use a slicer to generate gcode from the STL.

# Camera mount

It's a cylinder which is put around the kaleidoscope. It keeps light from entering the camera directly.
Screw holes for the Raspberry Pi Camera Module 3 are available, so that the camera lense sits perfectly
in the middle of the cylinder.

It is only available as a STEP file. Having an OpenSCAD file would be nice for better parameterization,
but I currently don't plan on working on one. Feel free to contribute.

# Fixating the Raspberry Pi

I got the lower half of this case, and simply screwed it to the board: https://www.thingiverse.com/thing:3723561
This way, the Raspberry Pi stays where it is.
