ZIG=gcc
TARGET=hello
SRC=hello.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(ZIG) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean


