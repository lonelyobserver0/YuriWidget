CFLAGS = -Wall -g $(shell pkg-config --cflags gtk+-3.0 webkit2gtk-4.0 json-glib-1.0)
LDFLAGS =  -pthread $(shell pkg-config --libs gtk+-3.0 webkit2gtk-4.0 json-glib-1.0) 

INCLUDES = -Iinclude -Isrc/server/headers

CLIENT_SRC = $(wildcard src/client/*.c)
CLIENT_BIN = build/yuriwidgetctl

SERVER_SRC = $(wildcard src/server/*.c)
SERVER_BIN = build/yuriwidget

.PHONY: build clean

build: $(CLIENT_BIN) $(SERVER_BIN)

$(CLIENT_BIN): $(CLIENT_SRC)
	$(CC) $(CFLAGS) $(INCLUDES) -o $@ $^

$(SERVER_BIN): $(SERVER_SRC)
	$(CC) $(CFLAGS) $(INCLUDES) -o $@ $^ $(LDFLAGS)

clean:
	rm -f $(CLIENT_BIN) $(SERVER_BIN)

setup: 
	mkdir build

PREFIX ?= /usr/local

install: all
	install -d $(PREFIX)/bin
	install -m 755 $(CLIENT_BIN) $(PREFIX)/bin/
	install -m 755 $(SERVER_BIN) $(PREFIX)/bin/
