# Development Hints

On this slide some development hints are summarized. These might change regularely if things
are properly integrated into the framework.

## Alpine Linux

* The root folder is a file system in RAM with a size of 1 GB. Packages installed with `apk add`
are lost at the next reboot unless the configuration is saved to the SD card with `lbu commit`.