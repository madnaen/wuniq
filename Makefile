WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/wuniq.wg -o wuniq

install: build
	mkdir -p $(PREFIX)
	cp wuniq $(PREFIX)/wuniq

clean:
	rm -f wuniq

test: build
	@sh tests/smoke.sh
