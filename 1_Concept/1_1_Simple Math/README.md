### Example Description
Demonstrates how to convert existing LabVIEW CPU math code to be accelerated on a GPU using [**CuLab**](https://www.ngene.co/gpu-toolkit-for-labview). It executes the same 1D single-precision floating-point (`T1D_SGL`) math operations on both CPU and GPU and displays `CPU results` and `GPU results` side by side for verification.


### Simple Mathematic.vi

<p align="center">
  <img alt="Simple Mathematic.vi Front Panel" src="https://github.com/user-attachments/assets/c39478b6-8d4c-49a3-9ad0-ef15147f391c" />
  <p align="center"><i>Simple Mathematic.vi Front Panel</i> <br/>
</p>

<br/>


### Instructions

1. Open `Simple Mathematic.vi` in LabVIEW.
2. Run the VI with the current setup.
3. Observe the results obtained by the CPU (`CPU results`) and GPU (`GPU results`).
4. Open the block diagram to inspect how the LabVIEW CPU code maps step-by-step to CuLab GPU VIs.


### [System Information](../README.md#system-information)


### Project VI Implementation

Implementation of the project VI is provided below.

1. **Data on CPU** — Input array data starts in standard LabVIEW CPU memory.
2. **CPU → GPU Data Transfer** — Allocates GPU memory and transfers input data to the GPU using `CU_Tensor_Create_Push.vi`.
3. **Math Operations on CPU and GPU** — Performs identical element-wise arithmetic on the CPU (native LabVIEW nodes) and on the GPU (`CU_Add.vi`, `CU_Square.vi`).
4. **GPU → CPU Data Transfer** — Pulls the computed GPU tensor back to LabVIEW CPU memory using `CU_Tensor_Pull.vi`.
5. **Result Comparison** — Displays the outputs in the `CPU results` and `GPU results` indicators for side-by-side verification.
6. **GPU Resource Cleanup** — Frees allocated GPU tensors using `CU_Destroy_All.vi` (with error reporting via `Simple Error Handler.vi`).

**Simple Mathematic.vi**
<p align="center">
  <img alt="Simple Mathematic.vi Block Diagram" src="https://github.com/user-attachments/assets/9d192e1d-b902-45d4-bd86-6344565b354d" />

  <p align="center"><i>Simple Mathematic.vi Block Diagram</i> <br/>
</p>

<br/>
