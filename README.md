# Acoustic Emission-Enabled Smart CDU Prototype

**Dashboard publication status:** the prototype is implemented, but GitHub Pages is not live yet because Pages has not been enabled for this repository. The deployment workflow is ready and will attempt to enable Pages, but the GitHub App used in this session is not authorized to create the Pages site. A repository owner must open **Settings → Pages**, choose **GitHub Actions** as the build/deployment source, then rerun the `Deploy static prototype to GitHub Pages` workflow. The expected live URL is [https://raghav1822.github.io/acoustic-emission-cdu-prototype/](https://raghav1822.github.io/acoustic-emission-cdu-prototype/).

This project reference combines an interactive, static browser dashboard with a MATLAB feature-extraction starting point and an engineering design/validation plan for adding external acoustic-emission (AE) sensing to a pumped two-phase direct-to-chip cooling CDU.

## What the prototype demonstrates

- Synthetic readings for inlet/outlet temperature, pressure, mass flow, heat load, and acoustic indicators.
- Interactive single-phase, boiling-onset, stable two-phase, and simulated off-normal scenarios; heat-load and sensor-position controls.
- Closed-loop diagram showing liquid supply, heated two-phase return, condenser, facility coolant, cold-plate AE sensors, and the read-only DAQ/MATLAB/dashboard path.
- CAD-style isometric layout inspired by the provided loop reference, with receiver, condenser, pump, cold-plate fixture, and connecting pipes.
- Both diagrams download as SVG (scalable/editable) or PNG (convenient image sharing).
- Rolling trend chart, derived-feature cards, advisory-state demonstration, local event log, and CSV export.
- MATLAB example features: RMS/peak, thresholded event count/rate, spectral centroid, dominant frequency, and high-band power fraction.

**Important:** The web dashboard is a UI simulation, not connected to a CDU or AE hardware. Its generated values, scenario labels, and CSV are synthetic; they do not prove boiling detection or safe operation. It is not a replacement for CDU controls, interlocks, or lab operating procedures. The MATLAB function is offline starter code, not a real-time acquisition or safety application.

## Engineering reference

Read [the integrated design, interfaces, assembly concept, and validation plan](docs/engineering-design.md) before treating this as a build reference. Hardware parameters, calibration, alert limits, and operating envelopes remain to be established for the selected equipment with the responsible lab engineer. Keep the module read-only; never bypass existing protections.

## Repository map

- `index.html` — dependency-free dashboard simulation for GitHub Pages.
- `assets/two-phase-cooling-loop.svg` — standalone downloadable loop and instrumentation diagram.
- `assets/two-phase-loop-isometric.svg` — standalone CAD-style isometric layout concept.
- `docs/engineering-design.md` — integrated prototype concept and next-semester build/verification requirements.
- `matlab/ae_feature_extraction.m` — MATLAB starter feature extraction for a waveform frame.
- `matlab/README.md` — usage and limitations.
- `.github/workflows/pages.yml` — static Pages deployment workflow.
