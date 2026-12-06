# OpenBH 6.0 X-CYBER: video enhancement

Package: enigma2-plugin-systemplugins-videoenhancement, revision r1.xcve1.

Adds Setup → Audio & Video → Video enhancement setup using the receiver’s Amlogic controls: video brightness/contrast, combined video and OSD brightness/contrast, lower/upper RGB clipping, hue and saturation. Slider 128 is neutral. Hue uses the kernel post-matrix hue control and preserves saturation. Cancel restores the values from entry to the preview.

Install through the image’s normal online software update and restart the GUI. This upgrades the existing image package; no separate plugin command is required. Applies to the XC xcyber OpenBH 6.0 image and its configured xc-images-openbh feed.

Validation: installed on the user’s xcyber OpenBH 6.0 build 005 with Python 3.14.9; GUI restart, menu traversal, all eight controls displayed, no new crash; remote brightness adjustment changed sysfs 0 → 8 and Cancel restored 0. Backend tests cover neutral values, range endpoints, hue/saturation preservation and RGB packing. Color accuracy and every setting’s visible result have not been measured.

Build integration and GPL-2.0 source are under sources/videoenhancement-xcyber. The UI is adapted from the OpenATV VideoEnhancementAML plugin in the local source snapshot. Kernel and drivers are unchanged. No user settings or subscriptions are included.
