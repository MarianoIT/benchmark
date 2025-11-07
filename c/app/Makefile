CC=gcc
CFLAGS=-Wall -Wextra -std=c99 -O2 -pthread
TARGET=server
SOURCE=server.c

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE) -lpthread

clean:
	rm -f $(TARGET)

run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run