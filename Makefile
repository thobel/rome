# Blood loads tests and "blood run" from its cache, outside the project.
# Give only the staged macOS copy an absolute install name.
.PHONY: run build test

run: build
	./rome-grid

ifeq ($(shell uname -s),Darwin)
RAYLIB ?= $(firstword $(wildcard /opt/homebrew/lib/libraylib.600.dylib /usr/local/lib/libraylib.600.dylib))

build test: Rome/lib/libraylib.dylib

Rome/lib/libraylib.dylib: $(RAYLIB)
	@test -f "$(RAYLIB)" || { echo "Set RAYLIB to the path of a Raylib 6.0 dylib."; exit 1; }
	mkdir -p $(@D)
	cp "$(RAYLIB)" "$@.tmp"
	chmod u+w "$@.tmp"
	install_name_tool -id "$(abspath $@)" "$@.tmp"
	codesign --force --sign - "$@.tmp"
	mv "$@.tmp" "$@"
endif

build:
	blood build rome.main -o rome-grid

test:
	blood test
