# DEFINITION OF PROGRAMS TO USE
CC := avr-gcc
AS := avr-as
OBJCPY := avr-objcopy
MEMLOADER := avrdude

SRC_DIR := src
BIN_DIR := bin
OBJ_DIR := obj

# TYPE OF VM TO BUILD
RUNTIME := register

SRC := $(wildcard $(SRC_DIR)/*.c) $(wildcard $(SRC_DIR)/$(RUNTIME).S)
OBJ := $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(patsubst $(SRC_DIR)/%.S, $(OBJ_DIR)/%.o, $(SRC)))

EXEC := $(BIN_DIR)/run
HEX := $(BIN_DIR)/run.hex

# ARCHITECTURE'S SPECIFICS
MCU_TARGET := atmega2560
CLOCK_SPD := 16000000L
CPU_TYPE := ATMEGA2560

# COMMUNICATION'S SPECIFICS
BAUDRATE := 115200
PROGRAMMER_ID := wiring
CONFIG_FILE := /etc/avrdude.conf
SERIAL_PORT := /dev/ttyACM0

AVR_INCLUDE := /usr/avr/include

CPPFLAGS := -Iinclude -I$(AVR_INCLUDE) -MMD -MP
CFLAGS := -Wall -g -O3 -mmcu=$(MCU_TARGET) -DBAUD=$(BAUDRATE) -DF_CPU=$(CLOCK_SPD)
ASFLAGS := -Wall -g -mmcu=$(MCU_TARGET) 
LDFLAGS := -Llib -mmcu=$(MCU_TARGET) -DF_CPU=$(CLOCK_SPD)
LDLIBS :=
OCFLAGS := -O ihex -j .text -j .data
MLFLAGS := -p$(MCU_TARGET) -b$(BAUDRATE) -c$(PROGRAMMER_ID) "-C$(CONFIG_FILE)" \
-P$(SERIAL_PORT) -D -v

ifeq ($(RUNTIME),stack)
	CFLAGS := $(CFLAGS) -DSTACK
else ifeq ($(RUNTIME),register)
	CFLAGS := $(CFLAGS) -DREGISTER
else
	CFLAGS := $(CFLAGS) -DACCUMULATOR
endif

.PHONY: all upload clean

all: $(HEX)

$(HEX): $(EXEC)
	@$(OBJCPY) $(OCFLAGS) $< $@

$(EXEC): $(OBJ)
	@mkdir -p $(@D)
	@$(CC) $(LDFLAGS) $(LDLIBS) $^ -o $@

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(@D)
	@$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.S
	@mkdir -p $(@D)
	@$(CC) $(CPPFLAGS) $(ASFLAGS) -c $< -o $@

upload: $(HEX)
	$(MEMLOADER) $(MLFLAGS) -Uflash:w:$(HEX)

clean:
	@$(RM) -rf $(BIN_DIR) $(OBJ_DIR)

-include $(patsubst %.o, %.d, $(OBJ))
