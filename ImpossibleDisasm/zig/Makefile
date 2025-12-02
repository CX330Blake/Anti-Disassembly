ZIG=zig
TARGET=hello
SRC=hello.zig

all: $(TARGET)

$(TARGET): $(SRC)
	$(ZIG) build-exe $(SRC)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean

