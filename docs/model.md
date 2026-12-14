# Initial patch geometry

[Configuration](../matlab/simulationConfig.m) · [Calculation](../matlab/calculatePatchDimensions.m)

The transmission-line approximation uses $f_0 = 2.45$ GHz, $\varepsilon_r = 2.2$, $h = 1.575$ mm and $c = 299792458$ m/s. The calculation uses SI units. Geometry creation converts lengths to millimetres.

$$
W = \frac{c}{2 f_0}\sqrt{\frac{2}{\varepsilon_r+1}}
$$

$$
\varepsilon_{eff} = \frac{\varepsilon_r+1}{2} + \frac{\varepsilon_r-1}{2}\left(1+12h/W\right)^{-1/2}
$$

$$
\Delta L = 0.412h\frac{(\varepsilon_{eff}+0.3)(W/h+0.264)}{(\varepsilon_{eff}-0.258)(W/h+0.8)},\qquad
L = \frac{c}{2 f_0\sqrt{\varepsilon_{eff}}} - 2\Delta L
$$

| Quantity | Independent evaluation |
| --- | ---: |
| Effective relative permittivity | 2.10878 |
| End extension per edge | 0.8302 mm |
| Patch width × length | 48.3687 × 40.4714 mm |
| Ground width × length | 60.3687 × 52.4714 mm |

The ground extends 6 mm on each side. The feed is 4.8 mm wide, with a 10.118 mm inset and a 1 mm gap on each side. The analytical model does not solve the input impedance of this feed. A separate full-wave run is required to evaluate matching.
