# EE 413 — AM vs. FM Modulation Comparison

MATLAB/Simulink R2025b simulation benchmarking Amplitude Modulation (AM) and Frequency Modulation (FM) across 10 quantitative metrics using real simulation CSV tables.

## Contents

- `plot_comparison_metrics.m` — Generates all 10 labeled MATLAB comparison figures (BER with 95% confidence bounds over 2,000 bits/SNR, bit-error count, output SNDR, output noise SNR, MSE, analog/binary 99% occupied bandwidth, bandwidth efficiency, transmit-envelope power, and PAPR).
- `results/` — `analog.csv` and `BER.csv` simulation output tables.
- `figures/` — High-resolution PNG exports (`01_BER.png` – `10_PAPR.png`).
- `All_Comparison_Figures.pdf` — Combined PDF of all 10 figures.
- `waveform_examples/` — AM and FM time-domain and spectrum plots at 30 dB SNR.
