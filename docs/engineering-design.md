# Engineering prototype reference

## Purpose and status

This repository provides a browser-based supervisory dashboard concept and a MATLAB feature-extraction starting point for the proposed acoustic-emission (AE) add-on to a pumped two-phase direct-to-chip CDU. The dashboard is an interactive **synthetic-data demonstration**, not a commissioned instrument or a physical prototype. It is not connected to sensors or a CDU; it does not demonstrate measured boiling detection, safety integrity, or validated thresholds. The engineering design below is the proposed integrated reference for the next semester's build and must be reviewed against the selected CDU, coolant, operating envelope, and lab safety requirements before construction.

## Final prototype concept and customer need

The proposed finished prototype is an external, removable monitoring layer. Two or more AE sensor locations are compared on a representative cold plate/manifold using repeatable clamp-on mounts. Each sensor feeds a shielded low-noise preamplifier and band-limiting/anti-alias conditioning stage, followed by simultaneous-sampling DAQ. The DAQ also records isolated/time-stamped CDU temperature, pressure, flow, and heater/load channels. A host PC runs feature extraction, data logging, the dashboard, and configurable advisory warnings. Nothing in the AE path actuates a valve, pump, heater, or CDU interlock.

This addresses the customer's information gap: conventional CDU signals describe bulk loop conditions, while AE may provide complementary evidence of local flow/boiling activity near a cold plate. It gives operators synchronized context and researchers a repeatable, labeled dataset to test whether AE features are useful. It does **not** infer local boiling as ground truth until independently validated against suitable reference measurements.

## System blocks and interfaces

| Subassembly | Reference design / interface | Integration and verification |
|---|---|---|
| AE sensors and mounts | Removable, repeatable clamp fixture; document sensor ID, location, orientation, contact force, surface prep, and coupling medium. Compare at least cold-plate inlet/outlet and manifold positions. | Reinstall each mount and repeat a reference acquisition; quantify placement/coupling repeatability before comparing locations. |
| Signal conditioning | Sensor-compatible preamplifier, shielded cabling, selectable gain, analog band-pass, and anti-alias filtering. Confirm input range and frequency response with the sensor and DAQ supplier data. | Inject a known test signal; record gain, passband, noise floor, clipping margin, and channel-to-channel consistency. |
| Synchronized DAQ | Simultaneous AE channels plus CDU/load channels; shared clock or timestamped sync marker; acquire raw waveforms and slow process signals. Choose sample rate and resolution from the sensor bandwidth and anti-alias requirement. | Verify clock alignment, dropped-sample detection, channel scaling, calibration metadata, and timestamp behavior under sustained logging. |
| CDU signal interface | Read-only, electrically isolated acquisition of available temperature, pressure, and flow signals; document each source's units, range, update rate, and interface. Do not write to the CDU. | Verify readback against CDU display/reference instrumentation across the approved range. If no approved isolated output exists, use independent calibrated sensors rather than probing control wiring. |
| Host and dashboard | MATLAB-first acquisition/analysis application; live feature and CDU trends, state/quality indicators, configuration, event log, and export. The website here is a UI simulation, not that acquisition application. | Run a sustained bench session; confirm usable display, CSV integrity, restart behavior, and explicit data-quality/fault indication. |
| Advisory logic | Configurable, versioned thresholds or baseline-relative indicators; require persistence/hysteresis and sensor/DAQ quality checks. Label outputs advisory. | Tune only on training runs, freeze settings, then report false alarms/missed detections on held-out labeled runs. |
| Enclosure and wiring | Grounded enclosure and strain-relieved, labeled sensor/DAQ wiring; separate low-level AE wiring from heater/pump power; provide safe service access. | Inspect bonding, cable routing, connector retention, and electrical safety with the lab's responsible engineer. |

**Configuration is intentionally TBD:** sensor type/bandwidth, gain/filter values, DAQ sample rate, thermal/pressure/flow limits, alert thresholds, mount force, and coupling must come from the selected hardware, coolant, CDU, instrument datasheets, and approved lab operating procedure. Do not treat demo values or dashboard scenarios as setpoints.

## How the integrated prototype is expected to work

1. With the CDU and all existing protections operating normally, the operator mounts and documents the AE sensors and verifies CDU read-only channels, calibration, interlocks, and DAQ health.
2. The acquisition application timestamps raw AE records and CDU/load values from a common clock/sync event; it preserves raw data and run metadata alongside derived features.
3. Short AE frames are checked for missing samples, clipping, and sensor health. The software derives amplitude/RMS, thresholded event count/rate, spectral features, and optional time-frequency features, while slower temperature, pressure, flow, and heater load are aligned to the same time base.
4. A dashboard trends signals, quality, operating phase label, and advisory indicators. When a validated indicator exceeds a configurable threshold for a configured duration, it emits a visible/audio advisory and records the trigger with context; it cannot change CDU operation.
5. The operator ends the run through the approved lab procedure. The data package includes raw/derived data, settings, sensor positions/coupling, calibration, run labels, software version, and notes for reproducibility.

## Validation plan and acceptance evidence

Run in order: (1) pump-on single-phase baseline over repeatable flow/load points; (2) controlled approach to independently confirmed boiling onset; (3) stable two-phase operation; (4) safe, pre-approved off-normal cases, only within the CDU and facility's existing safe envelope. Do not deliberately defeat protections or exceed approved limits. Use independent temperature/pressure/load reference measurements and an operator-assigned phase label; AE itself must not define its own ground truth.

Compare mount positions and coupling methods using repeated remounts. For each labeled condition report feature distributions, trends, signal-to-noise, sensor-to-sensor agreement, timing alignment, missed/dropped samples, warning latency, false-alarm rate, and missed-detection rate with uncertainty. Separate training and held-out runs. Publish the exact validated range and limitations; do not claim a boiling classifier works outside tested conditions.

The completed student deliverable should include the assembled and bench-verified module; CAD drawings for mount/enclosure; wiring and interface diagrams; MATLAB source; BOM with part numbers and alternatives; calibration and operating procedures; raw plus labeled validation dataset; and a performance/limitations report. A motion study is not material to this stationary sensing assembly; a verified CAD assembly and electrical/DAQ integration evidence are more useful references.

## Dashboard demonstration

The dashboard includes a loop diagram showing receiver/reservoir → pump → heated cold plate/evaporator → condenser → receiver, with a separate facility-coolant path through the condenser and an external AE/read-only measurement path into synchronized DAQ, MATLAB analysis, and supervisory warnings. It also includes a CAD-style isometric assembly concept based on the provided visual reference: receiver, finned condenser, horizontal pump, central cold-plate/heater fixture, connecting pipes, and an external AE sensor. Download either illustration as SVG for scalable editing or PNG for easy sharing. The isometric image is a conceptual replication, not manufacturing CAD; actual CDU plumbing, component mapping, dimensions, and mount details must be confirmed against the real rig before fabrication.

Use the scenario selector and heat-load slider to explore synthetic single-phase, onset, stable two-phase, and off-normal examples. Sensor location is a metadata control; it does not model actual mount response. Exported CSV rows are tagged `SIMULATED_NOT_HARDWARE` and are generated for UI demonstration only, not validation or control use.

## MATLAB starting point

`matlab/ae_feature_extraction.m` provides dependency-free frame features from a calibrated waveform: RMS, peak, crest factor, threshold-crossing event count, spectral centroid, dominant frequency, and a simple high-band power ratio. Review windowing, threshold, band edges, sample rate, and event dead time against sensor calibration and labeled experiments before use. The file is not a real-time DAQ driver, classifier, or safety-rated warning system.
