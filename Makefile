CFLAGS=-std=c99 -Wall -Wextra -Wpedantic -Werror

bin/syncattrs: src/syncattrs.c
	mkdir -p bin
	$(CC) $(CFLAGS) src/syncattrs.c -o bin/syncattrs

.PHONY:
clean:
	$(RM) bin/syncattrs

.PHONY:
install:
	cp -f bin/syncattrs /usr/local/bin/
