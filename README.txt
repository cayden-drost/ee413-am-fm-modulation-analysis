AM/FM COMPARISON FIGURES

These figures use the completed MATLAB/Simulink R2025b simulation from this
project, not hypothetical or fitted data. The input CSV tables are included.

Open All_Comparison_Figures.pdf to view all ten metric figures in one file.
The figures folder contains individual high-resolution PNGs and vector PDFs:
01 BER, with approximate 95% confidence intervals and zero-error upper bounds
02 Observed bit-error count (2000 bits per system at each SNR)
03 Output signal-to-noise-and-distortion ratio
04 Output noise SNR relative to each receiver's noiseless output
05 Message mean squared error
06 Analog-message occupied bandwidth
07 Binary-message occupied bandwidth
08 Binary-message bandwidth efficiency
09 Normalized transmit-envelope power
10 Peak-to-average envelope power ratio

The waveform_examples folder contains the previously generated AM and FM
time-domain and spectrum plots at 30 dB channel sample SNR.

TO GENERATE FIGURES FOR NEW RUNS
Copy plot_comparison_metrics.m into your AM_FM_Ready_to_Run folder. Run:

    results = compare_am_fm;
    plot_comparison_metrics('results');

Or open plot_comparison_metrics.m and click Run. By default it reads the
results subfolder beside the plotting file. It creates ten labeled MATLAB
figures and exports each as PNG and vector PDF. It does not rerun Simulink.
The supplied styled figures were rendered from the CSV tables with Python;
the MATLAB script plots the same metrics with MATLAB's native styling.

INTERPRETATION
- Lower BER, error count, and MSE are better; higher output SNR/SNDR is better.
- Zero observed errors is not proof of true zero BER. Triangles mark the
  approximate 95% upper bound. The slight horizontal offset makes AM and FM
  triangles visible when they overlap. Adjacent bit errors may be correlated,
  so the binomial confidence interval is an approximate summary.
- Occupied bandwidth is the clean-spectrum central 99% power span, including
  the carrier. Analog and digital messages have different bandwidths.
- Clean transmit bandwidth, power and PAPR do not change with channel noise,
  so those metrics use bars rather than repeating a constant SNR curve.
- Transmit power was normalized to one for both systems. This is intentional
  and does not show equal hardware DC consumption.
- Actual amplifier power efficiency was not simulated. PAPR and normalized
  signal power should not be presented as measured DC power efficiency.
- Analog tests use a two-tone message (500 Hz and 1500 Hz). Actual speech or
  music quality needs an audio-input run. Waveforms, output SNR and MSE are
  objective signal-quality measures, not a perceptual listening score.

Prepared with ChatGPT/Codex assistance for the EE 413 project.
