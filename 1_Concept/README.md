# CuLab Concept Examples

This directory contains foundational examples illustrating core **[CuLab](https://www.ngene.co/gpu-toolkit-for-labview)** concepts: moving LabVIEW math operations from CPU to GPU, managing GPU tensors (`Create`, `Push`, `Pull`, `Destroy`), and streaming continuously acquired data through a real-time GPU processing pipeline.

## Included Examples

|  | **Name** | **VI File** | **Description** |
|---|---|---|---|
| <img src="../_assets/logos/CuLab_Concept_Simple_Math.png" width="150" /> | [**1.1.&nbsp;Simple&nbsp;Math**](./1_1_Simple%20Math) | `Simple Mathematic.vi` | Demonstrates how to port existing LabVIEW CPU math code (`Add`, `Square`) to run on an NVIDIA GPU using CuLab tensor transfer and cleanup VIs (`CU_Tensor_Create_Push.vi`, `CU_Add.vi`, `CU_Square.vi`, `CU_Tensor_Pull.vi`, `CU_Destroy_All.vi`) and compares CPU vs. GPU outputs. |
| <img src="../_assets/logos/CuLab_Concept_Continuous_Acq_Processing.png" width="150" /> | [**1.2.&nbsp;Continuous&nbsp;Acquisition <br>and&nbsp;Processing**](./1_2_Continuous%20Acquisition%20and%20Processing) | `Data Acquisition and Processing.vi` | Demonstrates continuous microphone audio acquisition and real-time GPU-accelerated spectrogram processing (windowing, FFT, magnitude, and positive-frequency extraction) with live CPU/GPU execution switching. |

---

## System Information

### Software
- **LabVIEW Version:** 2020 x64
- **CuLab:** [CuLab — GPU Toolkit for LabVIEW](https://www.ngene.co/culab-download)

### Hardware
- **GPU:** PC with an NVIDIA CUDA-capable GPU and the latest GPU driver installed
- **Audio Input (for `1.2` only):** PC with a microphone input
