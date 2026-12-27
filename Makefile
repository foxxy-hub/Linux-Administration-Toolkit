CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -pedantic
TARGET := toolkit
SOURCE := main.cpp

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SOURCE)
	$(CXX) $(CXXFLAGS) $(SOURCE) -o $(TARGET)

clean:
	rm -f $(TARGET)
