.PHONY: all gen build install

all: install

CMAKE_FLAGS=\
    -DCMAKE_INSTALL_BINDIR=bin\
    -DCMAKE_INSTALL_DATAROOTDIR=share\
    -DCMAKE_INSTALL_INCLUDEDIR=include\
    -DCMAKE_INSTALL_LIBDIR=lib\
    -DCMAKE_BUILD_TYPE=Release\
    -DCMAKE_INSTALL_PREFIX=$(SRC_ROOT)/install\
    -DSDL_SHARED=OFF\
    -DSDL_STATIC=ON\
    -DSDL_TEST_LIBRARY=ON\
    -DSDL_TESTS=ON\
    -DSDL_DISABLE_INSTALL_DOCS=ON\
    -DSDL_RELOCATABLE=ON\
    -DSDL_VENDOR_INFO=libsdl.org

SRC_ROOT=c:/work/odin/sdl3
BUILD_ROOT=$(SRC_ROOT)/build
BUILD_TYPE=Release
export CC=c:/utils/llvm18.1.8/bin/clang.exe

gen:
	cmake.exe -S $(SRC_ROOT) -B $(BUILD_ROOT) -G Ninja $(CMAKE_FLAGS)

build: gen
	cmake.exe --build $(BUILD_ROOT) --verbose --config $(BUILD_TYPE)

install: build
	cmake.exe --install $(BUILD_ROOT) --verbose --config $(BUILD_TYPE)


