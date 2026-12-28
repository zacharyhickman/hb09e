ASM := asm6809
TARGET := monitor

SRCS := $(wildcard src/*.asm)
INCS := $(wildcard src/*.inc)

ENTRY := main.asm

BIN := $(TARGET).bin
HEX := $(TARGET).hex
LST := $(TARGET).lst
SYM := $(TARGET).sym
EXP := $(TARGET).exp

ASMFLAGS := -9 -v

PROGDEV := AM2732ADC

.PHONY: all clean flash hex

all: $(BIN) $(LST)

$(BIN) $(LST)&: $(SRCS) $(INCS)
	mkdir -p build
	cd src && $(ASM) $(ASMFLAGS) --bin -o ../build/$(BIN) -l ../build/$(LST) -s ../build/$(SYM) -E ../build/$(EXP) $(ENTRY)

hex: $(SRCS) $(INCS)
	mkdir -p build
	cd src && $(ASM) $(ASMFLAGS) --hex -o ../build/$(HEX) $(ENTRY)

flash: $(BIN)
	minipro -p $(PROGDEV) -s -w build/$(BIN)

clean:
	rm -f build/$(BIN) build/$(HEX) build/$(LST) build/$(SYM) build/$(EXP)
