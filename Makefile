# Makefile because why not (better start somewhere)
FLAGS := --target=arm-linux-gnueabi -nostdlib -static -fuse-ld=lld -march=armv6 -mfpu=vfp -mfloat-abi=soft -marm

TARGET := main
SOURCE := $(wildcard *.s)
OBJECTS := $(patsubst %s,%o, $(SOURCE))

$(TARGET): $(OBJECTS)
	clang $(FLAGS) $^ -o $@

assemble: $(TARGET)

%.o: %.s
	clang $(FLAGS) -c $< -o $@

run: $(TARGET)
	qemu-arm $(TARGET)

