CXX = g++
CXXFLAGS = -std=c++17 -Iinclude -g
OBJS = src/columnar_storage.o src/columnar_types.o

all: inmemory-columnar-db

inmemory-columnar-db: $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $^ -lm

src/columnar_storage.o: src/columnar_storage.cpp src/columnar_storage.h
	$(CXX) $(CXXFLAGS) -c $<

src/columnar_types.o: src/columnar_types.cpp src/columnar_types.h
	$(CXX) $(CXXFLAGS) -c $<

.PHONY: clean

clean:
	rm -f inmemory-columnar-db $(OBJS)