# SO-101 Robotic Arm Screwdriver
A screwdriver attachment for robotic arm SO-101

![Attachment on a real SO-101 Arm](pictures/screwdriver_on_arm.png)


Unscrew demo on a real TOSHIBA hard disk drive with T8H Torx (arm controlled via teleoperation)

https://github.com/user-attachments/assets/830673f3-909f-415e-ba4d-bc54fdcadd3e

https://github.com/user-attachments/assets/beadc6af-8448-452a-b313-244cc5646b2e


Videos on YouTube: [removing a hard drive screw](https://www.youtube.com/shorts/kUbSoWxgkpM), [close-up](https://www.youtube.com/shorts/xwI8-ZC1yTE)


Parts list:
- Magnets: 2 × neodymium disc magnets, 6 × 2 mm, solid, stacked and fixed with epoxy (**).
- Mounting screws: 4 × M3 × 10 mm socket head cap screws, DIN 912 / ISO 4762, class 12.9 (head Ø5.5 mm, height 3 mm, 2.5 mm hex socket).
- Servo: Feetech STS3215, with its stock aluminium disc horn (Ø20 mm, 4 × M3 on a 14 mm bolt circle).
- Bit: Torx bit, 4 mm hex shank, 28 mm long (e.g Xiaomi Mijia / Wiha precision set). 

## ** NOTE:

There are two versions of 3D bit screwdriver attachment in the repo:
1. [Attachment with open pocket](3d_model/stl/sts3215_screwdriver_chuck_open_pocket.stl)

   ![Attachment with open pocket](3d_model/figures/sts3215_screwdriver_chuck_open_pocket.svg)

2. [Attachment with closed pocket](3d_model/stl/sts3215_screwdriver_chuck_closed_pocket.stl)

   ![Attachment with closed pocket](3d_model/figures/sts3215_screwdriver_chuck_closed_pocket.svg)

The version with an open pocket is easier to print because it does not require you to stop 3D printing in order to insert neodymium disc magnets. But it does require you to use epoxy glue after you insert magnets in order to keep them in place. This version was used on a real robot. If you use the closed version, please pause the print just before the layer that starts at z = 7.8 mm. Most slicers label layers by their top height, so with 0.2 mm layers the pause goes at the layer marked 8.0 mm in PrusaSlicer, OrcaSlicer or Bambu Studio. In the slicer preview, make sure the magnet pocket is still open on the last layer before the pause and is covered on the next one. 

The OpenSCAD source files are included for both versions: [open pocket](3d_model/scad/sts3215_screwdriver_chuck_open_pocket.scad) and [closed pocket](3d_model/scad/sts3215_screwdriver_chuck_closed_pocket.scad). Edit the variables near the top of each file to adapt the part to another bit, magnet or servo horn.


## License
Copyright 2026 Nurgalym Syzdykov.
The models, drawings and documentation are licensed under the [Apache License 2.0](LICENSE).
