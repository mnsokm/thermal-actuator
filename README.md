# MEMS Design: Lever-Amplified Chevron Thermal Actuator & Capacitive Accelerometer

## Overview

This project presents the design, analytical modeling, fabrication, and experimental validation of two MEMS devices:

- **Lever-amplified Chevron Thermal Actuator**
- **Capacitive MEMS Accelerometer**

The designs were developed in **CleWin** and analyzed using analytical beam mechanics, thermal modeling, and electrostatic theory before fabrication and experimental testing.

---

## Objectives

### Thermal Actuator
- Achieve at least **30 μm output displacement**
- Operate below **15 V**
- Maximize displacement using lever amplification
- Maintain out-of-plane resonance above **1 kHz**

### Accelerometer
- Design a single-axis capacitive MEMS accelerometer
- Target resonance frequency around **2 kHz**
- Maximize sensitivity while preventing pull-in and stiction

---

# Thermal Actuator

## Design Methodology

The actuator consists of:

- Eight chevron thermal beams
- Shuttle mechanism
- 12:1 lever amplification
- Central compliant pivot
- Folded-beam tethers for support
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

# Capacitive Accelerometer

## Design Methodology

The accelerometer consists of:

- Large perforated proof mass
- Four folded flexure springs
- Differential capacitive comb fingers
- Mechanical displacement stops

Acceleration causes proof mass displacement, changing the differential capacitance between opposing comb fingers.

---

## Analytical Calculations

The design process included:

### Spring Design

Calculated:

- Folded beam dimensions
- System stiffness
- Resonant frequency

using Euler-Bernoulli beam theory.

### Proof Mass

Estimated:

- Mass
- Hole density
- Release perforation layout

using MATLAB.

### Capacitive Sensor

Derived:

- Static capacitance
- Small-signal electromechanical model
- Electrostatic spring softening
- Pull-in displacement
- Capacitance sensitivity

Predicted pull-in displacement:

- **1.33 μm**

---

## MATLAB Design Automation

MATLAB scripts were used to automatically compute:

- Spring dimensions
- Proof mass geometry
- Hole placement
- Comb finger count
- Static capacitance
- Sensitivity
- Resonance frequency
- Pull-in voltage
- Stress analysis
- Safety margins

This allowed rapid design iteration before fabrication.

---

## Experimental Results

Although fabrication was successful, testing could not be completed because:

- The proof mass adhered to the substrate after release.
- Capillary and surface forces exceeded the restoring force of the folded springs.

As a result, no meaningful acceleration measurements were obtained.

---

# Key Results

| Device | Result |
|---------|--------|
| Thermal actuator target | ≥30 μm |
| Maximum measured displacement | **119 μm** |
| Operating voltage | **10.8 V** |
| Predicted displacement @6.5V | 69.9 μm |
| Measured displacement @6.5V | 38.5 μm |
| Accelerometer resonance target | 2 kHz |
| Accelerometer status | Fabricated but unusable due to stiction |

---

# Technologies Used

- CleWin MEMS Layout
- MATLAB
- Analytical MEMS Modeling
- Beam Mechanics
- Thermal Analysis
- Electrostatic Modeling
- Silicon MEMS Fabrication
- Experimental Probe Station Testing

---

# Lessons Learned

- Analytical MEMS models provide strong first-order performance estimates but fabrication effects significantly influence real devices.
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