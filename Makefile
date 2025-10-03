CXX := g++
LINKER := -lglfw -lGL -lm -lX11 -lpthread -lXrandr -ldl -lassimp
SO_FILE_DIR := -L/usr/lib/x86_64-linux-gnu
SRC := src
SHADER := src/shader/shader.cpp
CAMERA := src/camera
MODEL := src/model/model.cpp
MESH := src/model/mesh.cpp
BLOOM_R := src/post/bloom/bloom_renderer.cpp
BLOOM := src/post/bloom/bloom.cpp
OUT := gl
BUILD := build

run: $(OUT)
	__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia ./$(BUILD)/$(OUT)

$(OUT): $(SRC)/main.cpp $(SHADER) $(MODEL) $(SRC)/glad.c $(MESH) $(BLOOM) $(BLOOM_R)
	if [ ! -d "$(BUILD)" ]; then mkdir $(BUILD); fi
	$(CXX) $^ -o $(BUILD)/$(OUT) $(LINKER) 

clean:
	rm -rf $(BUILD)
