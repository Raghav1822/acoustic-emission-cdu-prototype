# MATLAB analysis starting point

`ae_feature_extraction.m` computes example features from one calibrated AE waveform frame and its sample rate. It does not acquire data from hardware, synchronize CDU channels, classify boiling, or issue safety-critical alarms.

Example after adding this folder to the MATLAB path:

```matlab
fs = 1e6;                         % Replace with verified DAQ sample rate (Hz)
t = (0:9999)' / fs;
waveform = 0.02 * randn(size(t)); % Replace with calibrated sensor data
features = ae_feature_extraction(waveform, fs);
disp(features)
```

The function's threshold and frequency bands are demonstration defaults, not sensor specifications or operating limits. Set them using the sensor's calibrated passband, measured background noise, anti-alias filter, and labeled tests. Preserve raw frames and all acquisition/configuration metadata for reproducibility. Use the independent safety systems and approved CDU operating procedures at all times.
