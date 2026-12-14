CC := cc
CFLAGS := -O2 -Wall
SRCS := src/main.c src/greet.c
OBJS := $(SRCS:.c=.o)

greet-cli: $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@
