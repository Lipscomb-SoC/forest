CFLAGS   = -Wall -g
CXXFLAGS = -Wall -g -std=c++20

SRCS = main.c input.c rooms.c items.c inter.c
HDRS = input.h rooms.h rooms-desc.h items.h items-desc.h inter.h inter-even.h

.PHONY: all test clean

all: forest explore

# forest is rebuilt whenever any source or header changes
forest: $(SRCS) $(HDRS)
	$(CC) $(CFLAGS) -o $@ $(SRCS)

explore: explore.cpp
	$(CXX) $(CXXFLAGS) -o $@ $<

# explore runs ./forest; add more "./explore -t < file" lines as tests are written
#   coverage.txt  reaches the lines of code that allpaths.txt does not
#   states.txt    checks every room and item, and the state some events leave behind
#   rules.txt     checks behavior that can break while every line still runs
test: forest explore
	./explore -t < coverage.txt
	./explore -t < states.txt
	./explore -t < rules.txt
	./explore -t < allpaths.txt

clean:
	rm -f forest explore
