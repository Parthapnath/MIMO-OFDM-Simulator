# 📡 5G MIMO-OFDM Physical Layer Simulator

![MATLAB](https://img.shields.io/badge/MATLAB-R2020a%2B-blue?style=for-the-badge&logo=mathworks)
![Status](https://img.shields.io/badge/Status-Complete-success?style=for-the-badge)
![Focus](https://img.shields.io/badge/Focus-Telecommunications%20%7C%20Software%20Architecture-orange?style=for-the-badge)

An end-to-end, modular MATLAB simulation of a 5G wireless communication physical layer. This project models the complete data pipeline, demonstrating the impact of harsh channel environments (fading and noise) on advanced digital modulation schemes, and visualizes the statistical Bit Error Rate (BER) performance.

Designed to bridge the gap between core telecommunications theory and scalable software engineering, the codebase is structured for modularity, easy configuration, and algorithmic clarity.

---

## 🚀 Key Features

*   **Modular Architecture:** Clean separation of configuration, mathematical logic, and execution scripts.
*   **MIMO Spatial Multiplexing:** Implements multi-antenna transmission (default 2x2) with zero-forcing receiver equalization.
*   **OFDM Implementation:** Core Inverse Fast Fourier Transform (IFFT) subcarrier mapping with Cyclic Prefix (CP) insertion to eliminate Inter-Symbol Interference (ISI).
*   **Dynamic Channel Modeling:** Accurately simulates Rayleigh Fading (multipath propagation) alongside Additive White Gaussian Noise (AWGN).
*   **Monte Carlo Simulation:** Utilizes multi-frame loops to generate mathematically rigorous, statistical error probabilities.
*   **Automated Analytics:** Generates industry-standard Constellation Diagrams and Logarithmic Waterfall Curves (BER vs. SNR).

---

## 🧠 How It Works: The Data Pipeline

This simulation strictly follows the mathematical journey of a signal in a modern 5G network:

1.  **Transmitter (Tx):** A raw binary payload is generated and mapped into complex coordinates using **QAM** (Quadrature Amplitude Modulation). These symbols are split across multiple antennas (**MIMO**) and modulated onto orthogonal subcarriers using **OFDM**.
2.  **The Channel:** The signal is transmitted through a simulated atmospheric environment. It undergoes matrix multiplication to simulate **Rayleigh multipath fading** (signals bouncing off buildings) and is injected with **AWGN** (background static).
3.  **Receiver (Rx):** The distorted signal is captured. The receiver strips the cyclic prefix, performs an FFT to extract the subcarriers, and utilizes the pseudo-inverse of the channel matrix to equalize and untangle the MIMO streams before finally demodulating the symbols back into binary data.

---

## 📁 Directory Structure

```text
5G_MIMO_OFDM_Project/
├── main.m                  # Central execution script
├── config/
│   └── sim_parameters.m    # Centralized control variables (SNR, Antennas, Mod order)
├── src/
│   ├── generate_data.m     # Binary payload generator
│   ├── modulate_signal.m   # QAM modulation and OFDM/IFFT pipeline
│   ├── apply_channel.m     # Rayleigh fading and AWGN injection
│   └── receiver_chain.m    # Signal equalization and QAM demodulation
└── results/                # Output directory for generated performance plots
