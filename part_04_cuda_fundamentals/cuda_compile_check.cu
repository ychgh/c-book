__global__ void cuda_compile_check(int *value)
{
    if (threadIdx.x == 0 && blockIdx.x == 0) {
        *value = 1;
    }
}
