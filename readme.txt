- follow the "install the sdk manager" steps https://developer.garmin.com/connect-iq/sdk/
- download SDK "Connect IQ 6.3.0" and set as "Current SDK"
- download Device "Watches/Wearables Fenix 6S Pro / 6S Sapphire / ..."
- adjust ENV.BAT:
  - for generating the developer key, read %SDK_PATH%/CoreTopics.html#developerkeys

to run in simulator:
- run BUILD.BAT
- run STARTSIM.BAT
- run RUNINSIM.BAT

to put on actual device:
- run BUILDRELEASE.BAT
- connect device with cable to pc
- copy "bin/r25.prg" into <device>/GARMIN/APPS