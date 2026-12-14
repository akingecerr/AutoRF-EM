# AutoRF-EM

**Research in progress · MATLAB and CST Studio Suite**

This project takes a rectangular microstrip patch from an initial analytical design to a simulated reflection coefficient. The design target is 2.45 GHz. The first question is whether the simulated trace contains a plausible resonance inside the sweep.

[Design equations](docs/model.md) · [Sweep audit](docs/sweep.md) · [MATLAB entry point](matlab/main.m)

## What the sweep shows

![Archived S11 sweep with a minimum at the upper edge of the band](docs/sweep.svg)

The archived simulation reaches its lowest sampled S₁₁ at **3.000 GHz**, the upper edge of the sweep. At 2.450 GHz, S₁₁ is **−0.076 dB**. This trace does not establish an in-band resonance or a usable match. The geometry and setup files changed after the export.

## Inspect the design

With MATLAB open in [matlab/](matlab), the analytical stage can run independently of CST.

~~~matlab
config = simulationConfig();
antenna = calculatePatchDimensions(config)
~~~

The default inputs give an initial patch width of **48.369 mm** and length of **40.471 mm**.

## Run the full workflow

Use a fresh MATLAB session on Windows with a licensed CST installation and its COM interface available. Review [simulationConfig.m](matlab/simulationConfig.m) and run `main` from the MATLAB directory. The script clears the workspace and closes figures. Back up previous runs first. The exporter replaces `matlab/results/matlab_export/S11_export.txt`.

| Stage | Implementation |
| --- | --- |
| Initial dimensions | [calculatePatchDimensions.m](matlab/calculatePatchDimensions.m) |
| CST session and project | [startCST.m](matlab/startCST.m) and [createProject.m](matlab/createProject.m) |
| Geometry and excitation | [createAntenna.m](matlab/createAntenna.m) and [setupSimulation.m](matlab/setupSimulation.m) |
| Solver and post-processing | [runSimulation.m](matlab/runSimulation.m), [exportResults.m](matlab/exportResults.m) and [plotS11.m](matlab/plotS11.m) |

The next check is to rerun a fixed geometry revision and inspect the port, conductor connectivity and frequency span before tuning the inset.
