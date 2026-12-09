CROSS_COMPILE ?= aarch64-linux-gnu-
CC      := $(CROSS_COMPILE)gcc

CFLAGS  ?= -Wall -Wextra -O2
PICFLAGS := -fPIC
LDLIBS  :=

LIB     := libmessage.so
LIB_OBJ := message.o
APP     := hello
APP_OBJ := main.o

RPATH_FLAGS := -Wl,-rpath,'$$ORIGIN'

.PHONY: all clean

all: $(APP) $(LIB)

$(LIB_OBJ): message.c message.h
	$(CC) $(CFLAGS) $(PICFLAGS) -c message.c -o $@

$(LIB): $(LIB_OBJ)
	$(CC) -shared -Wl,-soname,$(LIB) $(LDFLAGS) $(LIB_OBJ) -o $@

$(APP_OBJ): main.c message.h
	$(CC) $(CFLAGS) -c main.c -o $@

$(APP): $(APP_OBJ) $(LIB)
	$(CC) $(LDFLAGS) $(APP_OBJ) -L. -lmessage $(RPATH_FLAGS) $(LDLIBS) -o $@

clean:
	rm -f $(APP) $(LIB) $(LIB_OBJ) $(APP_OBJ)
