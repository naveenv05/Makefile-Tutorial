SRC_FILES = $(shell find -name "*.c")
OBJ_FILES = $(SRC_FILES:%.c=%.o)
INCLUDE_FILES = $(shell find -iname "*.h" -exec dirname {} \; | sed "s/^./-I./g")

#$(info $(SRC_FILES) $(OBJ_FILES) $(INCLUDE_FILES))

all: test

run: all
	@./test

test: $(OBJ_FILES)
	gcc $^ -o $@

%.o: %.c
	gcc $(INCLUDE_FILES) -c $^ -o $@

clean:
	rm -f test $(OBJ_FILES)
