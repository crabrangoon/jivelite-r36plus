CFLAGS  += -I. -I/usr/include/luajit-2.1 -I/usr/local/include/SDL -I/usr/include/SDL -Wall -fPIC
LDFLAGS += -lluajit-5.1 -lm -lrt

DEPS    = ../jive.h ../common.h ../log.h

SOURCES += spectrum.c vumeter.c kiss_fft.c visualizer.c

OBJECTS = $(SOURCES:.c=.o)

all: $(OBJECTS)

$(OBJECTS): $(DEPS)

.c.o:
	$(CC) $(CFLAGS) $< -c -o $@

clean:
	rm -f $(OBJECTS)
