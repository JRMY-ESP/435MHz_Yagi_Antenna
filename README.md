
# 435 MHz Yagi-Uda Antenna


## Project Overview
This project focuses on the design, simulation, assembly, and chaterization of a 5 element Yagi antenna. This antenna was designed to operate the 435 MHz (70 cm) within the UHF band.



## Antenna Theory
The Yagi-Uda antenna is directional antenna which consist of a single feed driven element typically a dipole or folded antenna. The driven element is the only element that is directly excited via a current or voltage source. The rest of the antenna is parasitic. 

![alt text](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/bf9c63ed5ccc3550abffcef6945e9fe15db85092/Results/image-2.png)

The reflector labled "R" is positioned behind the driven element, and is typically longer than the driven element. As a result, this creates an inductive resistance [1].
The rest of the elements to the right are known as directors, typically directors are shorter than the resonant length. Directors encoruage wave propagation [1].


## Antenna Design

The wavelength is calculated from our desired operating frequency at 435 MHz.

$$
\lambda = \frac{c}{f} = \frac{3 \times 10^8}{435 \times 10^6} = 70 \text{ cm}
$$



The initial parasitic element dimensions were obtained from Table 10.6 in Balanis [2] for a 0.8λ Yagi-Uda configuration.

| Parameter | Normalized Length |
|---|---:|
| Reflector | 0.482λ |
| Director 1 | 0.428λ |
| Director 2 | 0.424λ |
| Director 3 | 0.428λ |
| Element Spacing | 0.20λ |
| Reference Diameter | 0.0085λ |
| Overall Array Length | 0.80λ |


The reference dimensions in the table 10.6 assumed an element diameter ratio of 0.0085.

## MATLAB Simulation

The antenna was modeled using MATLAB Antenna Toolbox to evaluate the characteristics prior to the assembly [MATLAB source code](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/b564cd985f1ddd64ca5c622a7865394a39201118/Code/Yagi_antenna_calc.m)

### Radiation Pattern
![image alt](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/2f713a60622ee07aa368454bb1084e2eb61d2f49/Plots/3d_Pattern.png)

### Gain and Directivity
![Elevation_Pattern](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/b564cd985f1ddd64ca5c622a7865394a39201118/Plots/Elevation_Pattern.png)
![Azimuth_Geomerty](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/b564cd985f1ddd64ca5c622a7865394a39201118/Plots/Azimuth_Pattern.png)

### Input Impedance 
![Input_impedance](https://github.com/JRMY-ESP/435MHz_Yagi_Antenna/blob/b564cd985f1ddd64ca5c622a7865394a39201118/Plots/Input_Impedance.png)
## Physical Fabrication
| Element | Calculated Length (mm) | Length (in) |
|---|---:|---:|
| Reflector | 328.23 | 12.92 |
| Driven Element | 317.20 | 12.49 |
| Director 1 | 290.99 | 11.46 |
| Director 2 | 288.23 | 11.35 |
| Director 3 | 290.99 | 11.46 |
| Element Spacing | 137.93 | 5.43 |
| Overall Array Length | 551.72 | 21.72 |

### Assembly
The directors and reflector were designed using 1/4" aluminum rods, while the driven element dipole used 1/4" brass rod, this allowed for an easier solder conenction with the coaxial cable.
The rods were mounted, and held in place with 3D printed parts, and M3 screws. 
<p align="left">
<img src="Results\Assembly.jpg" width="1000">
<img src="Results\Feed.jpg" width="1000">
<p>


## Experimental Measurements

The fabricated antenna resonated at a frequency of approximately 456 MHz, resulting in a 21 MHz deviation (4.83%) from the intended operating frequency of 435 MHz.

At 456 MHz, the antenna achieved an S11 magnitude of −16.42 dB, a VSWR of 1.331, and an input impedance of approximately 38.81 + j5.6 Ω. 

Further adjustments of the element lengths is required to shift the resonant frequency to 435Mhz, but in terms of results the antenna is preforming to an expected level.
### S11 Reflection Coefficent (dB)

<p align="left">
<img src="Results\s11_mag_432MHz.jpg" width="1000">
<img src="Results\s11_mag.jpg" width="1000">
<p>



### Smith Chart
<p align="left">
<img src="Results\s11_smith.jpg" width="1000">
<p>


### VSWR
<p align="left">
<img src="Results/s11_SWR_432MHz.jpg" width="1000">
<img src="Results\s11_SWR.jpg" width="1000">
<p>


## Future Improvements
- Adjusting the driven element length to shift towards the 435Mhz resonant frequency
- Implement a 1:1 balun, and or a tunable capacitor to impedance match
- Experiment with characterizing gain, front to back ratio, and radiation power

## References

[1] Antenna-Theory.com, "The Yagi-Uda Antenna."
[Online]. Available: https://www.antenna-theory.com/antennas/travelling/yagi.php.

[2] C. A. Balanis, Antenna Theory: Analysis and Design,
4th ed. Wiley, 2016, pp. 575–578.

