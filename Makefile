# Space is key: Reimagined! (PSP Edition) - build with the PSPSDK (https://pspdev.github.io). The GitHub workflow does this for you.
TARGET = SpaceIsKey
OBJS = src/main_psp.o src/game.o src/gfx.o src/levels.o
CFLAGS = -O2 -G0 -Wall -std=gnu99 -fno-strict-aliasing
CXXFLAGS = $(CFLAGS)
ASFLAGS = $(CFLAGS)
LIBS = -lpspaudio -lpspdisplay -lpspctrl -lm
BUILD_PRX = 1
EXTRA_TARGETS = EBOOT.PBP
PSP_EBOOT_TITLE = Space is key: Reimagined!
PSP_EBOOT_ICON = ICON0.PNG
PSPSDK = $(shell psp-config --pspsdk-path)
include $(PSPSDK)/lib/build.mak
