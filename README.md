# MEMS Design: Lever-Amplified Chevron Thermal Actuator 

## Overview

This project presents the design, analytical modeling, fabrication, and experimental validation of a lever-amplified Chevron Thermal actuator MEMS device.

The design is developed in **CleWin** and analyzed mostly using beam mechanics and thermal modeling. The final design was fabricated on a SOI (Silicon-On-Insulator) wafer and was experimented using probes.

---

## Objectives


- Achieve maximum possible displacement and at least **30 μm output displacement**
- Operate below **15 V**
- Maximize displacement using lever amplification
- Maintain out-of-plane resonance above **1 kHz**


---


## Design Methodology

The actuator consists of:

- Eight chevron thermal beams
- Shuttle mechanism
- 12:1 lever amplification
- Central pivot beam
- Folded-beam tethers to increase out-of-plane stiffness
- Release perforations to enable Vapor-HF etching

When voltage is applied:

1. Joule heating increases beam temperature.
2. Thermal expansion elongates the chevron beams.
3. The shuttle converts beam expansion into linear motion.
4. A lever amplifies the displacement by approximately **12×**.

---

## Analytical Calculations

The design was modeled using:

### Thermal Analysis
- Electrical resistance
- Power dissipation
- Thermal resistance
- Temperature rise
- Silicon thermal expansion

to estimate beam elongation.

### Mechanical Analysis

Calculated:

- Chevron actuator stiffness
- Pivot stiffness
- Folded tether stiffness
- Overall in-plane stiffness
- Out-of-plane stiffness
- Resonant frequency

Beam theory (clamped-guided and clamped-free models) was used throughout.

### Predicted Performance

| Parameter | Predicted |
|-----------|-----------|
| Operating voltage | 6.5 V |
| Beam elongation | 0.395 μm |
| Chevron displacement | 6.54 μm |
| Lever output displacement | **69.9 μm** |
| Out-of-plane resonance | **520 kHz** |

---

## Experimental Results

### Measured Performance

| Voltage | Measured Displacement |
|----------|----------------------|
| 6.5 V | 38.5 μm |
| 10.8 V | **119 μm** |

The design exceeded the required **30 μm** displacement while remaining below the maximum allowable voltage.

---

## Discussion

Measured displacement was lower than predicted due to several non-ideal effects:

- Temperature-dependent silicon resistivity
- Increased actuator stiffness during deformation
- Surface stiction between the lever and substrate
- Imperfect oxide release after fabrication

Several alternative lever and pivot designs were also fabricated and tested to investigate improved stiffness and displacement.


---

## MATLAB Design Automation

MATLAB script was used to automatically compute important values such as:
- Stiffness
- Stress
- Resonant Frequency

This allowed rapid design iteration before fabrication.

---

# Key Results

| Device | Result |
|---------|--------|
| Thermal actuator target | ≥30 μm |
| Maximum measured displacement | **119 μm** |
| Operating voltage | **10.8 V** |
| Predicted displacement @6.5V | 69.9 μm |
| Measured displacement @6.5V | 38.5 μm |

# Technologies Used

- CleWin 
- MATLAB
- SOI Fabrication
- Experimental Probe Station Testing

---

# Lessons Learned

- Fabrication effects significantly influence performance of real devices causing descrepancies between calculated and experimental results.
- Surface stiction remains one of the largest practical challenges in MEMS design.
- Structural stiffness, release holes, and fabrication constraints must be considered alongside theoretical optimization.
- MATLAB automation greatly accelerated iterative MEMS design and validation.

---

## Repository Contents

```
├── report.pdf
├── MATLAB/
│   └── design_script.m
├── CleWin/
│   └── layouts
├── images/
│   ├── actuator.png
│   ├── accelerometer.png
│   └── measurements.png
└── README.md
```

---

## Authors

- Daan Rorije
- Simon Timotei Tofan
- Minseo Kim