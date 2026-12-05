function features = ae_feature_extraction(waveform, sampleRateHz)
%AE_FEATURE_EXTRACTION Example AE features for one uniformly sampled frame.
%   FEATURES = AE_FEATURE_EXTRACTION(WAVEFORM, SAMPLERATEHZ) returns basic
%   amplitude, threshold-event, and single-sided spectral features.
%   Threshold and band edges below are placeholders; validate them for the
%   actual sensor, conditioning chain, sample rate, and labeled rig data.
%
%   This is offline analysis only. It is not a DAQ driver or safety system.

arguments
    waveform (:,1) {mustBeNumeric, mustBeFinite}
    sampleRateHz (1,1) {mustBeNumeric, mustBePositive, mustBeFinite}
end

x = double(waveform);
if numel(x) < 2
    error('ae_feature_extraction:FrameTooShort', ...
        'A frame must contain at least two samples.');
end

x = x - mean(x);
features.rms = sqrt(mean(x.^2));
features.peak = max(abs(x));
features.crestFactor = features.peak / max(features.rms, eps);

% Placeholder threshold and dead time; tune using measured background noise.
threshold = 5 * std(x);
active = abs(x) > threshold;
rising = find(diff([false; active]) == 1);
deadTimeSamples = max(1, round(100e-6 * sampleRateHz));
if isempty(rising)
    eventStarts = zeros(0, 1);
else
    eventStarts = rising([true; diff(rising) > deadTimeSamples]);
end
frameDurationSeconds = numel(x) / sampleRateHz;
features.eventCount = numel(eventStarts);
features.eventRateHz = features.eventCount / frameDurationSeconds;

n = numel(x);
window = 0.5 - 0.5 * cos(2 * pi * (0:n-1)' / (n-1));
spectrum = abs(fft(x .* window));
positiveBins = 1:(floor(n / 2) + 1);
magnitude = spectrum(positiveBins);
frequencyHz = (positiveBins - 1)' * sampleRateHz / n;
power = magnitude .^ 2;

features.spectralCentroidHz = sum(frequencyHz .* magnitude) / max(sum(magnitude), eps);
[~, peakIndex] = max(magnitude(2:end));
features.dominantFrequencyHz = frequencyHz(peakIndex + 1);

% Placeholder split-band ratio; it is not a calibrated diagnostic feature.
highBand = frequencyHz >= 100e3 & frequencyHz <= min(500e3, sampleRateHz / 2);
features.highBandPowerFraction = sum(power(highBand)) / max(sum(power), eps);
features.frameDurationSeconds = frameDurationSeconds;
features.sampleRateHz = sampleRateHz;
end
