# CuLab Compression Examples & Benchmark

This project demonstrates GPU-accelerated lossless data compression, file/folder archiving, integrity validation, and performance benchmarking in LabVIEW using **[CuLab](https://www.ngene.co/gpu-toolkit-for-labview)** (powered by NVIDIA nvCOMP).

It supports CuLab's GPU compression algorithms—**ANS**, **Bitcomp**, **Deflate**, **GDeflate**, **Gzip**, **LZ4**, **Snappy**, and **Zstandard** (alongside an uncompressed **Raw** baseline for benchmarking)—and progresses from simple in-memory signal compression to single-file and multi-file `.ngcmp` compression, a CPU-based 7-Zip comparison, and a full multi-metric benchmark suite.

## System Information
### Software
- **LabVIEW Version:** 2020 x64
- **CuLab Version:** [5.3.1](https://www.ngene.co/culab-download)
- **Optional (for 7-Zip comparison):** [7-Zip](https://www.7-zip.org/) installed at `C:\Program Files\7-Zip\7z.exe` (required by `3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi` / `Comperess_7Zip.ps1`)

### Hardware
- **GPU:** NVIDIA CUDA-capable GPU (CUDA 13.x / nvCOMP 6 supported by CuLab 5.3.1)
----

# Project Contents


<p align="center">
<img alt="Compress.lvproj Project Explorer" src="https://github.com/user-attachments/assets/c5802878-f479-453b-b61b-f67083740760" />

</p>

<br/>

The project (`Compress.lvproj`) includes five top-level VIs along with sample binary datasets (`Data Samples/`), type definitions (`Controls/`), helper SubVIs (`SubVIs/`), report output (`Reports/`), and a PowerShell 7-Zip wrapper (`Comperess_7Zip.ps1`).

## 1_Compress_SImple_Signal.vi

Demonstrates basic in-memory GPU compression and decompression of a simulated sinusoidal `I16` signal (`CU_Sine_Pattern.vi` → `CU_To_I16.vi` → `CU_Compress.vi` → `CU_Decompress.vi`).

- **Signal Simulation:** Configure `Amplitude`, `Cycles`, and `# of Samples`.
- **Compression Setup:** Configure `Method`, `Level`, `Chunk_Size(B)`, `Bitshuffle_Mode`, `Byteshuffle_Mode`, and `Data_Sparsity`.
- **Results & Verification:** Displays `Compression Ratio`, compression/decompression execution metrics (`Exec_Time`), lossless round-trip verification (`Orig == Decomp`), and an `Original vs Decompressed Signal` graph.

<p align="center">
<img alt="Front Panel of 1_Compress_Sիmple_Signal.vi" src="https://github.com/user-attachments/assets/7558e018-92d0-40fa-b0fe-49f876ae7bda" />

<div align="center"><i>Front Panel of 1_Compress_SImple_Signal.vi</i></div>
<br/>

<p align="center">
<img alt="Block Diagram of 1_Compress_SImple_Signal.vi" src="https://github.com/user-attachments/assets/79b75521-c34d-4f09-a383-d5b5b8e6436a" />

<div align="center"><i>Block Diagram of 1_Compress_SImple_Signal.vi</i></div>
<br/>

## 2_Compress_Single_File.vi

Compresses a single binary file into CuLab's `.ngcmp` format using segmented streaming (`CU_Read_from_File.vi`, `CU_Compress_Write_to_File.vi`, `CU_Compress_Close_File.vi`) with a configurable `Segment Size(B)`.

- **Exploration Mode:** Uses `Find_Best_CR_Algorithm.vi` to sweep selected `Methods`, `Chunk Sizes(2^n)`, and optionally `All Data Types?` to locate either the **Fastest** or **Best Compression** configuration before compressing.
- **Validation & Metrics:** Supports post-compression verification (`Validate Compressed File?` via `CU_Compress_Validate_Compressed_File.vi`) and reports `Total Size`, `Compressed Size`, `Compression Ratio`, `BandWidth`, `Elapsed Time`, `Valid?`, and `Progress(%)`.


<p align="center">
<img alt="Front Panel of 2_Compress_Single_File.vi" src="https://github.com/user-attachments/assets/ebd199d1-0924-4240-93cd-1086e111fa08" />

<div align="center"><i>Front Panel of 2_Compress_Single_File.vi</i></div>
<br/>

<p align="center">
<img alt="Block Diagram of 2_Compress_Single_File.vi" src="https://github.com/user-attachments/assets/4fd7f085-375e-4a35-abc8-d04d15bf3c92" />

<div align="center"><i>Block Diagram of 2_Compress_Single_File.vi</i></div>
<br/>

## 3_1_Compress_Multiple_Files_in_Folder.vi

Recursively compresses all files inside a `Folder Path` into `.ngcmp` files in a `Destination` directory on the GPU.

- **Configuration:** Supports `Segment Size(B)`, `DataType`, `Compress Setup`, optional `Explore Best CR` auto-tuning (with `Crop From Input`), and per-file integrity checking (`Validate Compressed File?`).
- **Results:** Displays a per-file table (`File Path`, `File Size`, `Compressed Size`, `Valid?`) along with aggregate metrics (`Total File Size`, `Total After Comp`, `Total CR`, `Total Time(s)`).

<p align="center">
<img alt="Front Panel of 3_1_Compress_Multiple_Files_in_Folder.vi"src="https://github.com/user-attachments/assets/9d44ff6a-7ee8-4a1e-b532-078a71e0f9a6" />


<div align="center"><i>Front Panel of 3_1_Compress_Multiple_Files_in_Folder.vi</i></div>
<br/>

<p align="center">
<img alt="Block Diagram of 3_1_Compress_Multiple_Files_in_Folder.vi" src="https://github.com/user-attachments/assets/96615256-bbfb-41ce-86e1-e2617574a1b4" />

<div align="center"><i>Block Diagram of 3_1_Compress_Multiple_Files_in_Folder.vi</i></div>
<br/>

## 3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi

CPU-based counterpart to `3_1_Compress_Multiple_Files_in_Folder.vi` that invokes `Comperess_7Zip.ps1` via `System Exec.vi` to compress all files in a folder with 7-Zip.

- **Configuration:** Supports `7z` and `zip` archive formats, methods (such as `LZMA2`, `Deflate`, `Deflate64`, `BZip2`), compression levels (`0: Copy (Store)`, `1: Fastest`, `5: Normal (Default)`, `7: Maximum`, `9: Ultra`), and optional archive validation (`7z t`).
- **Results:** Reports matching per-file and aggregate size, compression ratio, bandwidth, elapsed time, and validation metrics for direct comparison with CuLab GPU compression.


<p align="center">
<img alt="Front Panel of 3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi" src="https://github.com/user-attachments/assets/62de8a8a-3e58-4636-9a21-a69472aab96e" />

<div align="center"><i>Front Panel of 3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi</i></div>
<br/>

<p align="center">
<img alt="Block Diagram of 3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi" src="https://github.com/user-attachments/assets/684d3ccb-8917-4e04-922c-0138e93804c1" />

<div align="center"><i>Block Diagram of 3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi</i></div>
<br/>


## 4_Compression_Benchmark(with File).vi

Comprehensive GPU compression and storage I/O benchmarking suite comparing CuLab algorithms against an uncompressed **Raw** baseline across configurable file sizes/read sizes, chunk sizes (powers of 2), iteration counts, compression levels, and bitshuffle modes (`NONE`, `MSB_FIRST`, `LSB_FIRST`).

- **Setup & Estimation:** Includes per-algorithm enablement and graph color configuration, workspace memory estimation (`Estimate WS Size` / `Estimate Memory Usage`), progress tracking, a `Report Table`, and a `Data Type Support Table`.
- **Graph Report Tabs & Best Settings Ranking:** Generates eight benchmark plots and highlights top configurations for each workload:
  1. **Comp_BW vs Chunk Size** — Pure in-memory GPU compression bandwidth (GB/s) across chunk sizes.
  2. **CR vs Chunk Size** — Compression ratio across chunk sizes (highest `CR`).
  3. **CompBW vs CR** — Compression speed vs. ratio trade-off, ranked by `(CR - 1) × CompBW`.
  4. **DeComp BW vs Chunk Size** — Pure in-memory GPU decompression bandwidth (GB/s) across chunk sizes.
  5. **DeComp_BW vs CR** — Read-heavy workload trade-off, ranked by `(CR - 1) × DeCompBW`.
  6. **DeComp_BW vs Comp_BW** — Two-way throughput comparison, ranked by geometric mean (`GeoMean`).
  7. **Comp_Write_BW vs Chunk Size** — Real-world compress-and-write throughput to disk (GB/s); curves above `Raw` write faster than uncompressed data.
  8. **DeComp_Read_BW vs Chunk Size** — Real-world read-and-decompress throughput from disk (GB/s); curves above `Raw` load faster than uncompressed data.
- **Export:** Writes `Summary_Report.csv` and PNG chart exports to `Reports/` (or a custom `Report Destination`).

<p align="center">
<img alt="Front Panel of 4_Compression_Benchmark(with File).vi" src="https://github.com/user-attachments/assets/e9d41633-65bf-4d6d-8b23-abd33e0c7af1" />

<div align="center"><i>Front Panel of 4_Compression_Benchmark(with File).vi</i></div>
<br/>

<p align="center">
<img alt="Graph Report of 4_Compression_Benchmark(with File).vi (Compression Bandwidth vs Compression Ratio)" src="../_assets/4_1_Compression/4_Compression_Benchmark_Report.jpg" />
</p>
<div align="center"><i>Graph Report of 4_Compression_Benchmark(with File).vi (Compression Bandwidth vs Compression Ratio)</i></div>
<br/>

<p align="center">
<img alt="Block Diagram of 4_Compression_Benchmark(with File).vi" src="https://github.com/user-attachments/assets/dad40d9d-0cfb-443a-9a0a-4aa9c627484f" />

<div align="center"><i>Block Diagram of 4_Compression_Benchmark(with File).vi</i></div>
<br/>

## Supporting Files & Folders

- **`Data Samples/`** — Sample binary datasets (`CSG_Complex.bin`, ~10.2 MB; `I16_Complex.bin`, ~10.24 MB) ready for immediate testing.
- **`Controls/`** — Custom LabVIEW type definitions (`.ctl`) for benchmark configuration, exploration settings, and collected results.
- **`SubVIs/`** — Helper VIs for parameter exploration, best-configuration selection, file segmentation, graph formatting, and report table generation.
- **`Comperess_7Zip.ps1`** — PowerShell wrapper around `7z.exe` invoked by `3_1_Compress_Multiple_Files_in_Folder_with_7Zip.vi`.
- **`Reports/`** — Default output folder for exported CSV benchmark summaries (`Summary_Report.csv`) and PNG plots.
