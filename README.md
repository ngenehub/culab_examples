# CuLab (GPU Accelerated Toolkit for LabVIEW) Examples

This repository contains a collection of examples, demos, and benchmarks demonstrating how to use [CuLab](https://www.ngene.co/gpu-toolkit-for-labview) (GPU Accelerated Toolkit for LabVIEW) for high-performance GPU computing.

## [1. Concept](./1_Concept)
Foundational examples illustrating core CuLab concepts: offloading LabVIEW math to the GPU, tensor memory management, and continuous real-time acquisition & processing.<br/><br/>

|  | **Name** | **Description** | **Blog / Video** |
|---|---|---|---|
| <img src="./_assets/logos/CuLab_Concept_Simple_Math.png" width="150" /> | [**1.1.&nbsp;Simple&nbsp;Math**](./1_Concept/1_1_Simple%20Math) | **Simple Math:** Demonstrates how to port existing LabVIEW CPU math code (`Add`, `Square`) to run on an NVIDIA GPU using CuLab tensor transfer and cleanup VIs and compares CPU vs. GPU outputs. | |
| <img src="./_assets/logos/CuLab_Concept_Continuous_Acq_Processing.png" width="150" /> | [**1.2.&nbsp;Continuous&nbsp;Acquisition <br>and&nbsp;Processing**](./1_Concept/1_2_Continuous%20Acquisition%20and%20Processing) | **Continuous Acquisition & Processing:** Continuous microphone audio acquisition and real-time GPU-accelerated spectrogram processing (windowing, FFT, magnitude, positive-frequency extraction) with live CPU/GPU switching. | |

<br/><br/>

## [2. Demos](./2_Demo)
Interactive GPU-accelerated demos comparing CuLab against CPU-based LabVIEW implementations.<br/><br/>

|  | **Name** | **Description** | **Blog / Video** |
|---|---|---|---|
| <img src="./_assets/logos/CuLab_Mandelbrot_Zoom_Demo.png" width="150" /> | [**2.1.&nbsp;Mandelbrot&nbsp;Zoom <br>Demo**](./2_Demo/2_1_Mandelbrot_Zoom_Demo) | **Mandelbrot Zoom Demo:** End-to-end Mandelbrot zoom animation benchmark comparing CuLab against a CPU-based LabVIEW implementation (up to **25×** speedup: **23.5 s** vs **579 s**). | [Video](https://youtu.be/45Oxfp0NO1c?si=fIFQxx88915GPpDP) |
| <img src="./_assets/logos/CuLab_RTSA_FM_Demodulation.png" width="150" /> | [**2.2.&nbsp;RTSA&nbsp;FM <br>Demodulation**](./2_Demo/2_2_RTSA_FM_Demodulation) | **Real-Time Spectrum Analysis & FM Demodulation:** Streams RF IQ data from a TDMS file for DDC, filtering, FM demodulation, audio playback, and waterfall monitoring (up to **22×** speedup vs LabVIEW). | [Video](https://youtu.be/7bgtF0vozMA?si=fUHSkk06OSuy0rMe) |

<br/><br/>

## [3. Benchmarks](./3_Benchmarks)
GPU benchmarks comparing CuLab performance against LabVIEW, Python ([CuPy](./3_Benchmarks/CuPy)), and NI's [GPU Analysis Toolkit (lvgpu)](https://www.vipm.io/package/national_instruments_lib_ni_gpu_analysis_toolkit_64_bit/).<br/><br/>

|  | **Name** | **Description** | **Blog / Video** |
|---|---|---|---|
| <img src="./_assets/logos/CuLab_Benchmark_FFT1D.png" width="150" /> | [**3.1.&nbsp;FFT1D**](./3_Benchmarks/3_1_FFT1D) | **1D Fast Fourier Transform:** Compare 1D FFT execution time across input sizes up to 67M samples (up to **40×** vs LabVIEW, **4×** vs CuPy). | |
| <img src="./_assets/logos/CuLab_Benchmark_GEMM.png" width="150" /> | [**3.2.&nbsp;GEMM**](./3_Benchmarks/3_2_GEMM) | **General Matrix Multiplication:** Compare matrix multiplication (M × N) up to 8192 × 8192 (up to **109×** vs LabVIEW, **7×** vs CuPy). | |
| <img src="./_assets/logos/CuLab_Benchmark_Conv1D.png" width="150" /> | [**3.3.&nbsp;Conv1D**](./3_Benchmarks/3_3_Conv1D) | **1D Convolution:** Compare 1D convolution execution time across input sizes up to 8.3M samples (up to **85×** vs LabVIEW, **3×** vs CuPy). | |
| <img src="./_assets/logos/CuLab_Benchmark_Mandelbrot.png" width="150" /> | [**3.4.&nbsp;Mandelbrot**](./3_Benchmarks/3_4_Mandelbrot) | **Mandelbrot Set Computation:** Compare Mandelbrot set computation across resolutions from 100 to 1000 (up to **40×** vs LabVIEW, **3×** vs CuPy). | |
| <img src="./_assets/logos/CuLab_vs_lvgpu_Heat_Equation.png" width="150" /> | [**3.5.&nbsp;Heat&nbsp;Equation <br>Solver**](./3_Benchmarks/3_5_Heat_Equation_Solver_CuLab_vs_lvgpu) | **Heat Equation Solver & GEMV:** Compare implementation simplicity and GPU performance between CuLab and NI GPU Analysis Toolkit for solving the heat equation and GEMV. | [Blog](https://www.ngene.co/post/culab-gpu-toolkit-for-labview-simplicity-performance-and-functionality) |
| <img src="./_assets/logos/CuLab_vs_lvgpu_Multi_Channel_FFT.png" width="150" /> | [**3.6.&nbsp;Multi-Channel <br>FFT**](./3_Benchmarks/3_6_Multi-channel_FFT_CuLab_vs_lvgpu) | **Multi-Channel FFT:** Compare multi-channel FFT GPU implementation and performance using CuLab versus NI GPU Analysis Toolkit. | |

<br/><br/>

## [4. Compression](./4_1_Compression)
GPU-accelerated lossless data compression examples and benchmarks using CuLab (powered by NVIDIA nvCOMP).<br/><br/>

|  | **Name** | **Description** | **Blog / Video** |
|---|---|---|---|
| <img src="./_assets/logos/CuLab_Compress_Simple_Signal.png" width="150" /> | [**4.1.&nbsp;Compress <br>Simple&nbsp;Signal**](./4_1_Compression#1_compress_simple_signalvi) | **In-Memory Signal Compression:** Compress and decompress a simulated sinusoidal I16 signal on the GPU with lossless round-trip verification and timing metrics. | |
| <img src="./_assets/logos/CuLab_Compress_Single_File.png" width="150" /> | [**4.2.&nbsp;Compress <br>Single&nbsp;File**](./4_1_Compression#2_compress_single_filevi) | **Single-File Compression (.ngcmp):** Stream-compress a binary file in segments with automatic algorithm/chunk-size exploration and integrity validation. | |
| <img src="./_assets/logos/CuLab_Compress_Multiple_Files.png" width="150" /> | [**4.3.&nbsp;Compress&nbsp;Multiple <br>Files&nbsp;in&nbsp;Folder**](./4_1_Compression#3_1_compress_multiple_files_in_foldervi) | **Batch Folder Compression (GPU):** Recursively compress all files in a folder to `.ngcmp` archives on the GPU with optional auto-tuning and per-file validation. | |
| <img src="./_assets/logos/CuLab_Compress_Multiple_Files_7Zip.png" width="150" /> | [**4.4.&nbsp;Compress&nbsp;Multiple <br>Files&nbsp;(7-Zip)**](./4_1_Compression#3_1_compress_multiple_files_in_folder_with_7zipvi) | **Batch Folder Compression (7-Zip CPU):** CPU-based 7-Zip counterpart (`7z`/`zip`) for direct speed and compression-ratio comparison against CuLab GPU compression. | |
| <img src="./_assets/logos/CuLab_Compression_Benchmark.png" width="150" /> | [**4.5.&nbsp;Compression <br>Benchmark&nbsp;(with&nbsp;File)**](./4_1_Compression#4_compression_benchmarkwith-filevi) | **Compression & I/O Benchmark Suite:** Benchmark CuLab algorithms (ANS, Bitcomp, Deflate, GDeflate, Gzip, LZ4, Snappy, Zstandard) vs Raw across chunk sizes, memory bandwidth, disk I/O throughput, and CSV/PNG reporting. | |

<br/><br/>
