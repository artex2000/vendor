.PHONY: all gen build install

all: install

SRC_ROOT=c:/work/odin/raylib
BUILD_ROOT=$(SRC_ROOT)/build
BUILD_TYPE=Release
export CC=c:/utils/llvm18.1.8/bin/clang.exe

CMAKE_FLAGS=\
    -DCMAKE_INSTALL_BINDIR=bin\
    -DCMAKE_INSTALL_DATAROOTDIR=share\
    -DCMAKE_INSTALL_INCLUDEDIR=include\
    -DCMAKE_INSTALL_LIBDIR=lib\
    -DCMAKE_BUILD_TYPE=$(BUILD_TYPE)\
    -DCMAKE_INSTALL_PREFIX=$(SRC_ROOT)/install


gen:
	cmake.exe -S $(SRC_ROOT) -B $(BUILD_ROOT) -G Ninja $(CMAKE_FLAGS)

build: gen
	cmake.exe --build $(BUILD_ROOT) --verbose --config $(BUILD_TYPE)

install: build
	cmake.exe --install $(BUILD_ROOT) --verbose --config $(BUILD_TYPE)


