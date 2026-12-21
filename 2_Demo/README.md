# CuLab Demos

This directory contains interactive GPU-accelerated demos built with **[CuLab](https://www.ngene.co/gpu-toolkit-for-labview)**, comparing end-to-end execution performance against CPU-based LabVIEW implementations.

## Included Demos

|  | **Name** | **Description** | **Demo Video** |
|---|---|---|---|
| <img  src="https://github.com/user-attachments/assets/0f7730bc-9b83-4227-9e16-9028be86da2f" width="300px" /> | [**2.1.&nbsp;Mandelbrot&nbsp;Zoom <br>Demo**](./2_1_Mandelbrot_Zoom_Demo) | End-to-end Mandelbrot zoom animation benchmark comparing `Mandelbrot_CuLab.vi` against `Mandelbrot_LabVIEW.vi`, achieving up to **25×** speedup (**CuLab: 23.5 s** vs **LabVIEW: 579 s**). | [Video](https://youtu.be/45Oxfp0NO1c?si=fIFQxx88915GPpDP) |
| <img src="https://github.com/user-attachments/assets/6ecc9d8c-55ea-4de8-a1dc-a0aa4663d068" width="300px" /> | [**2.2.&nbsp;RTSA&nbsp;FM <br>Demodulation**](./2_2_RTSA_FM_Demodulation) | Real-time spectrum analysis, spectrogram waterfall monitoring, DDC channelization, FM demodulation, and audio playback from a 40 MHz RF TDMS stream (`RTSA_FM_Demodulation.vi`), achieving up to **22×** speedup vs LabVIEW. | [Video](https://youtu.be/7bgtF0vozMA?si=fUHSkk06OSuy0rMe) |
---
## Performance Summary

| Demo | Project File | CuLab Speedup vs LabVIEW |
|---|---|---|
| **[2.1. Mandelbrot Zoom Demo](./2_1_Mandelbrot_Zoom_Demo)** | `Mandelbrot_Zoom_Demo.lvproj` | **Up to 25×** (`23.5 s` vs `579 s`) |
| **[2.2. RTSA FM Demodulation](./2_2_RTSA_FM_Demodulation)** | `RTSA_FM_Demodulation.lvproj` | **Up to 22×** |

---

## System Information

### Software
- **LabVIEW Version:** 2020 x64
- **CuLab Version:** [5.0.1](https://www.ngene.co/culab-download)

### Hardware
- **CPU:** Intel(R) Core(TM) i7-8700K
- **GPU:** NVIDIA GeForce RTX 2080 Ti
