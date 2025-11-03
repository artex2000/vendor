.PHONY: all obj

APP_NAME = dt.exe
SRC_DIR = C:\work\odin\work\dt
BUILD_DIR = $(SRC_DIR)\build
LINK = C:\utils\llvm18.1.8\bin\clang.exe
STATIC_RAYLIB = C:\work\odin\raylib\install\lib\raylib.lib
#ODIN_LLVM = C:\work\odin\root\bin\llvm\windows\LLVM-C.lib
LINK_FLAGS = -fuse-ld=lld-link -Xlinker /subsystem:console -Xlinker /MANIFEST:EMBED
OBJS = dt.obj dt-bytes.obj dt-dt.obj dt-fmt.obj dt-io.obj dt-math.obj dt-mem.obj dt-raylib.obj dt-reflect.obj dt-runtime.obj dt-strconv.obj\
	   dt-strconv_decimal.obj dt-strings.obj dt-time.obj dt-utf8.obj dt-utf16.obj
LIBS = -lkernel32 -luser32 -lgdi32 -lwinmm -lshell32

all: $(BUILD_DIR) $(APP_NAME)

$(BUILD_DIR):
	mkdir $@

obj: $(SRC_DIR)/dt.odin
	cd $(BUILD_DIR) && odin.exe build $< -file -build-mode=object

$(APP_NAME): obj
	cd $(BUILD_DIR) && $(LINK) $(LINK_FLAGS) -o $@ $(OBJS) $(STATIC_RAYLIB) $(LIBS)


