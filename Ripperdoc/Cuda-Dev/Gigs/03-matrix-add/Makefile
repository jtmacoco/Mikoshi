# 03-matrix-add — RTX 3060 (sm_86)
NVCC      ?= nvcc
ARCH      ?= sm_86
NVCCFLAGS := -O3 -lineinfo -std=c++17 -arch=$(ARCH)

TARGET := matadd
SRCS   := main.cu kernel.cu
# Block shape, e.g. make run BLOCK=256x1
BLOCK  ?= 16x16
# Kernel to profile: col or row
K      ?= col

.PHONY: all run check profile profile-full ptxas clean

all: $(TARGET)

$(TARGET): $(SRCS) kernel.cuh
	$(NVCC) $(NVCCFLAGS) -o $@ $(SRCS)

# Edge-case tests + benchmark of both kernels; output also saved to test_output.txt
run: $(TARGET)
	./$(TARGET) --block $(BLOCK)

# Out-of-bounds check on the edge-case sizes only (the sanitizer is slow)
check: $(TARGET)
	compute-sanitizer --tool memcheck --error-exitcode 1 ./$(TARGET) --block $(BLOCK) --tests-only

# Key ncu sections for one kernel: make profile K=row BLOCK=256x1
profile: $(TARGET)
	ncu --section SpeedOfLight --section MemoryWorkloadAnalysis_Tables --section LaunchStats --section Occupancy \
	    -k regex:add_x_$(K) ./$(TARGET) --block $(BLOCK) --profile $(K)

# Full report (open with ncu-ui)
profile-full: $(TARGET)
	ncu --set full -k regex:add_x_$(K) -o matadd_$(K)_$(BLOCK) -f ./$(TARGET) --block $(BLOCK) --profile $(K)

# Registers / spills per kernel
ptxas:
	$(NVCC) $(NVCCFLAGS) -Xptxas -v -c kernel.cu -o /dev/null

clean:
	rm -f $(TARGET) *.ncu-rep test_output.txt
