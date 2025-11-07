AS=as
LD=ld
TARGET=server
SOURCE=server.s

# Assembly flags for x86-64
ASFLAGS=--64
# Linker flags for x86-64 static binary
LDFLAGS=-m elf_x86_64 -s

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(AS) $(ASFLAGS) $(SOURCE) -o $(TARGET).o
	$(LD) $(LDFLAGS) $(TARGET).o -o $(TARGET)
	rm -f $(TARGET).o

clean:
	rm -f $(TARGET) $(TARGET).o

run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run