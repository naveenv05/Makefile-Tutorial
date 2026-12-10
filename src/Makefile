SRC_FILES = $(shell find -name "*.c")
OBJ_FILES = $(SRC_FILES:%.c=%.o)

$(info $(SRC_FILES) $(OBJ_FILES))

all: test
	@./test

test: $(OBJ_FILES)
	gcc $^ -o $@

%.o: %.c
	gcc -c $^ -o $@

clean:
	rm -f test $(OBJ_FILES)
