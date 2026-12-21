# CuLab Benchmarks

This directory contains GPU benchmarks evaluating **[CuLab](https://www.ngene.co/gpu-toolkit-for-labview)** performance against **LabVIEW**, **Python ([CuPy](https://cupy.dev))**, and NI's **[GPU Analysis Toolkit (`lvgpu`)](https://www.vipm.io/package/national_instruments_lib_ni_gpu_analysis_toolkit_64_bit/)**.

## Included Benchmarks

### CuLab vs LabVIEW vs CuPy

- **[3.1. FFT1D](./3_1_FFT1D)** (`FFT1D_Top.vi` / `CuPy/3_1_FFT_CuPy.py`) – 1-dimensional Fast Fourier Transform
- **[3.2. GEMM](./3_2_GEMM)** (`GEMM_Top.vi` / `CuPy/3_2_GEMM_CuPy.py`) – General Matrix Multiplication
- **[3.3. Conv1D](./3_3_Conv1D)** (`Conv1D_Top.vi` / `CuPy/3_3_Conv1D_CuPy.py`) – 1-dimensional Convolution
- **[3.4. Mandelbrot](./3_4_Mandelbrot)** (`Mandelbrot_Top.vi` / `CuPy/3_4Mandelbrot_CuPy.py`) – Mandelbrot set computation

### CuLab vs NI GPU Analysis Toolkit (lvgpu)

- **[3.5. Heat Equation Solver](./3_5_Heat_Equation_Solver_CuLab_vs_lvgpu)** (`Heat_Equatio_Solver_Benchmark.lvproj`) – Heat Equation Solver and GEMV comparison between CuLab and `lvgpu` ([Blog Post](https://www.ngene.co/post/culab-gpu-toolkit-for-labview-simplicity-performance-and-functionality))
- **[3.6. Multi-channel FFT](./3_6_Multi-channel_FFT_CuLab_vs_lvgpu)** (`Multi-channel FFT.lvproj`) – Multi-channel FFT comparison between CuLab and `lvgpu`

### Supporting Folders

- **[CuPy](./CuPy)** – Python (CuPy) benchmark scripts, setup guide (`CuPy_Benchmark_Setup.pdf`), batch runner (`Python_Run_ALL.bat`), and recorded CSV reports in [`./CuPy/results`](./CuPy/results) (`<script_folder>/results`).
- **[Results](./Results)** – Recorded LabVIEW/CuLab/CuPy CSV tables and comparison plots.
- **[_utils](./_utils)** – Shared LabVIEW helper VIs for timing comparisons, SI-notation CSV export, CPU detection, results directory setup, and graph formatting.

---

## Performance Summary (CuLab vs LabVIEW vs CuPy)

### CuLab Performance Gain vs LabVIEW

| Benchmark | Mean | Max |
|---|---|---|
| **FFT1D** | 15.09 | 39.76 |
| **GEMM** | 32.70 | 109.4 |
| **Conv1D** | 21.16 | 84.85 |
| **Mandelbrot** | 22.06 | 40.08 |

CuLab provides significant performance improvements—at least **40×** for large problem sizes across all tasks—and gains can reach up to **110×** for computationally intensive operations such as large matrix multiplications.

### CuLab Performance Gain vs CuPy

| Benchmark | Mean | Max |
|---|---|---|
| **FFT1D** | 1.92 | 3.92 |
| **GEMM** | 2.54 | 7.02 |
| **Conv1D** | 2.15 | 3.23 |
| **Mandelbrot** | 2.29 | 2.99 |

CuLab consistently outperforms CuPy, achieving **at least a 90%** average speedup and up to **7×** improvement for low-latency tasks. This is due to CuLab's optimized GPU kernels and efficient memory management, which minimize overhead, whereas CuPy incurs additional latency from Python-level execution and general-purpose wrappers.

---

## Benchmark Workflow

To replicate the `3_1`–`3_4` benchmark results or run them on different hardware and software configurations:

1. Run the CuPy benchmark scripts in [`./CuPy`](./CuPy) (see [CuPy/README.md](./CuPy/README.md) and `CuPy_Benchmark_Setup.pdf`). CuPy benchmark reports (CSV files) are saved in `<script_folder>/results` (i.e., [`./CuPy/results`](./CuPy/results)).
2. Open the corresponding top-level VI (`*_Top.vi`) inside `3_1_FFT1D`, `3_2_GEMM`, `3_3_Conv1D`, or `3_4_Mandelbrot`.
3. Set the CuPy CSV report path from [`./CuPy/results`](./CuPy/results) in the VI (when comparing against CuPy) and run the VI to measure CuLab and LabVIEW timings and log results to [`./Results`](./Results).

For each benchmark, the top-level VI generates two graphs:

- **Execution Time Graph** – Displays execution time for **CuLab**, **LabVIEW**, and **CuPy** across all tested data sizes.
- **CuLab Performance Gain Graph** – Shows the speedup of **CuLab** compared to LabVIEW and CuPy.

---

## System Information

### Software
- **LabVIEW Version:** 2020 x64
- **CuLab Version:** 5.0.1
- **CuPy Version:** 13.6.0

### Hardware
- **CPU:** Intel(R) Core(TM) i7-8700K
- **GPU:** NVIDIA GeForce RTX 2080 Ti
