# Reading the archived sweep

[Original two-column export](../data/S11_export.txt) · [Plot](sweep.svg)

The header gives frequency in GHz and the magnitude of S₁₁ in dB. All 1,001 rows contain finite values and the frequencies increase strictly. The file spans 2 to 3 GHz at a nominal 1 MHz spacing. The graph uses the exported points without smoothing.

| Check | Value |
| --- | ---: |
| S₁₁ at 2.450 GHz | −0.075998208 dB |
| Minimum S₁₁ | −0.25698876 dB |
| Frequency at minimum | 3.000 GHz |
| Interior minimum | No |

The exporter checks whether the index of the lowest sample lies strictly between the first and last indices. An endpoint minimum leaves the resonance estimate undefined. Even an interior minimum would require additional checks for depth and stability.

## Reproduction limits

This is simulated data. The export predates edits to the configuration, geometry and simulation setup. No bench measurement or matching revision of the solver project accompanies it. For a repeat run, record the source revision, material model, port reference, mesh settings and solver log alongside a new export.

SHA-256 of the original export

`14c760b223210c52564ef740476c9bc3083f86e2dfb0d44dc66278c5b78d2b1e`
