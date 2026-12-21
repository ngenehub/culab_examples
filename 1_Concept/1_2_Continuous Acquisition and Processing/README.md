### Example Description
Demonstrates continuous microphone audio acquisition and real-time GPU-accelerated spectral processing in LabVIEW using [**CuLab**](https://www.ngene.co/gpu-toolkit-for-labview). Users can switch live between **CPU** and **GPU** execution while viewing the resulting `Spectrogram`.


### Data Acquisition and Processing.vi

<p align="center">
  <img alt="Data Acquisition and Processing.vi Front Panel" src="https://github.com/user-attachments/assets/21211699-b912-4d7d-8446-38df264aba17" />
  <p align="center"><i>Data Acquisition and Processing.vi Front Panel</i> <br/>
</p>

<br/>

- **`Sound Device ID`** — Selects the microphone / audio input device.
- **`Computing Device`** — Toggles real-time signal processing between **CPU** (LabVIEW) and **GPU** (CuLab).
- **`window`** — Selects the FFT windowing function (`None`, `Hanning`, `Hamming`, `Blackman-Harris`, `Exact Blackman`, `Blackman`, `Flat Top`, `4 Term B-Harris`, `7 Term B-Harris`, `Low Sidelobe`, `Blackman Nuttall`).
- **`Stop`** — Stops the continuous acquisition loop and releases audio and GPU resources.
- **`Spectrogram`** — Displays real-time time–frequency amplitude (`Time` vs. `Frequency (bins)` / `Amplitude`).


### Instructions

1. Open `Data Acquisition and Processing.vi` in LabVIEW.
2. Select the proper sound input device using the `Sound Device ID` control.
3. Run the VI.
4. Switch between **CPU** and **GPU** execution using the `Computing Device` control (and optionally change the FFT `window` function) while observing the `Spectrogram` display.
5. Click `Stop` to stop execution cleanly.
6. Open the block diagram to inspect how continuous acquisition and GPU acceleration are implemented.


### [System Information](../README.md#system-information)


### Project VI Implementation

Implementation of the project VI is provided below.

1. **Sound Device Configuration** — Configures the microphone for continuous sampling (`Sound Input Configure.vi`, `Continuous Samples`).
2. **GPU Tensor Pre-allocation** — Creates a reusable GPU tensor for incoming acquired audio frames (`CU_Tensor_Create.vi`).
3. **FFT Window Generation on CPU** — Generates the selected windowing pattern on the CPU (`AllCosWindow (DBL).vi`).
4. **Window CPU → GPU Transfer** — Transfers the windowing pattern once to GPU memory (`CU_Tensor_Create_Push.vi`).
5. **Continuous Data Acquisition** — Reads audio buffers continuously in the processing loop (`Sound Input Read (DBL).vi`).
6. **Acquired Data CPU → GPU Transfer** — Pushes each acquired frame into the pre-allocated GPU tensor (`CU_Tensor_Push.vi`).
7. **Windowing** — Applies element-wise window multiplication on the GPU (`CU_Multiply.vi`).
8. **FFT Computation** — Computes the Fast Fourier Transform on the GPU (`CU_FFT.vi`, compared against `Real FFT.vi` / `FFT.vi` on CPU).
9. **Magnitude Calculation** — Computes the absolute value of the FFT spectrum (`CU_Absolute.vi`).
10. **Positive Frequency Extraction** — Extracts the positive-frequency half of the spectrum (`CU_Array_Size.vi`, `CU_Array_Subset.vi`).
11. **GPU → CPU Transfer & Display** — Pulls the processed spectrum back to CPU memory (`CU_Tensor_Pull.vi`) and updates the `Spectrogram` display.
12. **Resource Cleanup** — Releases GPU memory (`CU_Destroy_All.vi`) and closes the sound input task (`Sound Input Clear.vi`) when stopped.

**Data Acquisition and Processing.vi (GPU / CuLab)**

<p align="center">
  <img alt="Data Acquisition and Processing.vi Block Diagram (GPU / CuLab)" src="https://github.com/user-attachments/assets/f3371b4a-7bed-436c-b1fe-bf48c65f1b52" />
  <p align="center"><i>Data Acquisition and Processing.vi Block Diagram (GPU / CuLab)</i> <br/>
</p>

<br/>

**Data Acquisition and Processing.vi (CPU / LabVIEW)**

<p align="center">
  <img alt="Data Acquisition and Processing.vi Block Diagram (CPU / LabVIEW)" src="https://github.com/user-attachments/assets/f7c2ff00-5431-487a-b64e-572dc0753ee2" />
  <p align="center"><i>Data Acquisition and Processing.vi Block Diagram (CPU / LabVIEW)</i> <br/>
</p>

<br/>
