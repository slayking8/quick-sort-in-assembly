.PHONY: clean

# --- Makefile Variables ---

ASSEMBLER := nasm
ASSEMBLER_FLAGS := -f elf64 -g -F dwarf

ENTRY := main
LINKER := ld
LINKER_FLAGS := -e $(ENTRY)

TARGET := qs

OBJS := sorter.o utils.o
SRCS := sorter.asm utils.o


# --- Makefile Rules ---

all: $(TARGET)

$(TARGET): $(OBJS)
	$(LINKER) $(LINKER_FLAGS) $(OBJS) -o $(TARGET)

%.o: %.asm
	$(ASSEMBLER) $(ASSEMBLER_FLAGS) $< -o $@

clean:
	rm -f $(TARGET) $(OBJS)
