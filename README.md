# SOI-MEMS Lever-Amplified Thermal Actuator

![Layout](https://img.shields.io/badge/Layout-CleWin-blue)
![Technology](https://img.shields.io/badge/Technology-SOI_MEMS-green)
![Actuation](https://img.shields.io/badge/Actuation-Electrothermal-orange)

**A silicon chevron thermal actuator with mechanical displacement amplification, designed and experimentally tested as part of a University of Twente MEMS project.**

The objective was to achieve **at least 30 µm of displacement below 15 V**. Several pivot and tether geometries were explored to balance a large useful stroke with mechanical support, resistance to unwanted motion, and reliable release from the substrate. The main design reached approximately **119 µm at 10.8 V**.

## Demonstration

<p align="center">
  <a href="media/variants/top-bottom-support/top-bottom-support.mp4"><img src="media/variants/top-bottom-support/preview.gif" alt="Animated excerpt showing the top and bottom support variant during actuation" width="360"></a>
</p>

*Top/bottom support variant: a 14-second excerpt at the original playback speed. The main-design measurements are reported separately below.*

[Watch the full demonstration](media/variants/top-bottom-support/top-bottom-support.mp4)

<!-- Optional native GitHub video player: upload media/variants/top-bottom-support/top-bottom-support.mp4 in GitHub's README editor and paste its generated asset URL on a separate line here. -->

## Contents

- [Requirements and fabrication design rules](#requirements-and-fabrication-design-rules)
- [SOI fabrication and release holes](#soi-fabrication-and-release-holes)
- [Actuator layout and operating principle](#actuator-layout-and-operating-principle)
- [Suspension design and resonance](#suspension-design-and-resonance)
- [Pivot and tether variants](#pivot-and-tether-variants)
- [Essential calculations](#essential-calculations)
- [Experimental results and lessons learned](#experimental-results-and-lessons-learned)
- [Files, tools and credits](#files-tools-and-credits)

## Requirements and fabrication design rules

The geometry was constrained by both the mechanical requirements and the available SOI fabrication process. These rules were considered before drawing the mask in CleWin.

| Requirement or process rule | Value / implication |
|---|---|
| Output displacement target | **≥30 µm** |
| Operating-voltage ceiling | **15 V**; the target stroke should be reached below this limit |
| Out-of-plane natural-frequency design requirement | **Above 1 kHz**, assessed analytically |
| SOI layer thicknesses | **25 µm device silicon / 2 µm buried oxide / 400 µm handle silicon** |
| Usable chip design area | **7.5 × 7.5 mm** |
| Minimum feature size in the process document | **Larger than 3.5 µm** |
| Approximate lateral oxide underetch | **5–10 µm** |
| Solid width for structures intended to release | **No part wider than 10 µm**; wider structures need suitably distributed openings |
| Structures intended to remain fixed | Minimum width **50 µm**; the project used anchors at least **70 × 70 µm** |
| Bond-pad guidance | Minimum **200 × 200 µm**; **500 × 500 µm** recommended for inexperienced wire bonding |

The report specifies nominal **3.5 µm** pivot and tether widths, which sit at the stated process boundary. Its perforation-area and anchor choices are project decisions; they should be distinguished from the process document's minimum requirements.

## SOI fabrication and release holes

The device is patterned in the top silicon layer of a **silicon-on-insulator (SOI)** wafer. The buried silicon dioxide initially supports the structures. Removing that oxide beneath the moving regions creates the gap that allows the actuator and lever to move, while oxide remains beneath sufficiently wide anchors.

The supplied process uses the following sequence, summarized here without the individual equipment recipes:

| Stage | Purpose |
|---|---|
| SOI preparation and oxide masking | Prepare the wafer and patterned etch masks |
| Device-layer lithography and DRIE | Transfer the CleWin geometry through the **25 µm** silicon device layer |
| Backside lithography and DRIE | Form the chip-separation trenches through the handle layer |
| Cleaning, mask removal and vapor-HF release | Expose and selectively remove buried oxide beneath the moving structures |
| Chip separation and inspection | Remove the surrounding frame and inspect/test the devices |

**DRIE** alternates silicon etching and sidewall-passivation steps to produce deep features. **Vapor HF** reaches the buried oxide through the etched openings and removes it laterally beneath the device silicon.

### Why release-hole size and placement matter

Large silicon structures need release holes so that HF vapor can reach the oxide underneath them. **Both opening size and distribution matter:** an opening that is large enough to fabricate will still be ineffective if the remaining solid regions are too wide for the available underetch.

The project report specifies perforations with an area of **at least 40 µm²**. A square opening with that area has a side length of approximately **6.3 µm**; a **7 × 7 µm** opening, for example, has an area of **49 µm²**. The 40 µm² criterion is the project's chosen value, rather than a separate minimum hole-area rule in the process document.

The perforated lever visible in the photographs and layout provides etchant access across a structure wider than the process's **10 µm solid-width release guideline**. Residual oxide can keep a poorly released structure attached to the substrate. This became an important practical consideration when a larger lever was found stuck during testing.

<table>
  <tr>
    <td align="center"><img src="media/fabrication/sample-box.webp" alt="University of Twente MEMS project sample box" width="260"></td>
    <td align="center"><img src="media/fabrication/fabricated-chips.webp" alt="Fabricated MEMS chips in a storage tray" width="260"></td>
  </tr>
  <tr>
    <td align="center">Project samples</td>
    <td align="center">Fabricated chips</td>
  </tr>
</table>

## Actuator layout and operating principle

<p align="center">
  <img src="media/layout/clewin-layout.png" alt="CleWin mask layout showing the chevron actuator, shuttle, lever, pivot, folded tethers and release perforations" width="900">
</p>

Applying voltage across the electrical pads drives current through the silicon chevron beams. **Joule heating** raises their temperature, causing thermal expansion. The pre-angled beams push a central shuttle, which acts on the short input arm of the lever. Rotation about the compliant pivot produces a larger displacement at the long output arm.

| Main-design parameter | Value |
|---|---:|
| Chevron structure | Four pairs of angled beams |
| Chevron beam length / width / thickness | **400 / 7 / 25 µm** |
| Initial chevron angle | **3°** |
| Lever input / output arm | **100 / 1200 µm** |
| Geometric lever ratio | **12:1** |
| Lever width / thickness | **20 / 25 µm** |
| Pivot length / width | **155 / 3.5 µm** |
| Folded-tether leg length / width | **125 / 3.5 µm** |
| Pivot-to-tether attachment distance | **150 µm** |

Fillets with a radius of at least **10 µm** were used at critical connections to reduce stress concentrations. The shuttle was narrowed locally to accommodate the lever's sideways movement.

<p align="center">
  <img src="media/actuator/chevron-shuttle-closeup.webp" alt="Microscope close-up of the chevron beams and central shuttle connection" width="420">
</p>

## Suspension design and resonance

The central mechanical trade-off is **displacement versus support stiffness**. A compliant pivot and suspension allow a larger stroke, but leave the lever more susceptible to unwanted motion. Adding support improves resistance to deflection while also increasing the mechanical load opposing the actuator.

The direction of stiffness matters:

- **In-plane compliance** is needed for the intended actuator and lever movement. Excessive stiffness in this direction reduces the output displacement.
- **Out-of-plane stiffness, in the z direction**, helps keep the lever suspended above the substrate and provides a restoring force against downward deflection and adhesion.
- **Unwanted in-plane rotation or swinging** must also be restrained without excessively limiting the useful stroke.

Increasing effective stiffness raises a mode's natural frequency; vibration amplitude also depends on damping and excitation. The **>1 kHz out-of-plane requirement** was therefore considered alongside displacement and stress when exploring different pivots and tethers.

The **25 µm device-layer thickness** and narrow flexure widths also make bending stiffness direction dependent, helping combine useful in-plane compliance with greater resistance to out-of-plane bending.

The report's frequency calculation used a simplified stiffness–mass model. A long lever can also bend locally, particularly near its tip, so passing that simplified check did not establish immunity to stiction. The videos demonstrate actuation; they are not measurements of modal frequencies or damping.

## Pivot and tether variants

Different support geometries were fabricated and tested to explore this trade-off. The following photographs and clips show the variants; they do not constitute a controlled ranking of stiffness or vibration performance.

### Straight flexures and short-pivot trial

Straight flexures provide a simple compliant support. Changing pivot length changes the resistance to lever rotation and the stress associated with a given deflection.

<table>
  <tr>
    <td align="center"><img src="media/variants/straight-pivot/lever-at-rest.webp" alt="Straight-flexure lever photographed near its resting position" width="285"></td>
    <td align="center"><img src="media/variants/straight-pivot/lever-deflected.webp" alt="Straight-flexure lever photographed in a deflected position" width="285"></td>
  </tr>
  <tr>
    <td align="center">Near the resting position</td>
    <td align="center">Deflected lever</td>
  </tr>
</table>

The short-pivot trial is shown separately in this clip:

<p align="center">
  <a href="media/variants/straight-pivot/short-pivot.mp4"><img src="media/variants/straight-pivot/preview.gif" alt="Animated excerpt of the short-pivot variant moving" width="320"></a>
</p>

[Watch the full short-pivot video](media/variants/straight-pivot/short-pivot.mp4) · Preview: first 12 seconds, original speed.

<!-- Optional native GitHub video player: upload media/variants/straight-pivot/short-pivot.mp4 and paste its generated asset URL on a separate line here. -->

### Top/bottom support variant

Supports on opposite sides of the lever were explored as another suspension arrangement. Their placement and dimensions affect the balance between rotational compliance and restraint of unwanted movement. Its motion is shown in the [demonstration above](#demonstration).

### Triangular pivot

The triangular support changes the distribution of material around the flexure and was tested as an alternative to the straight support geometry.

<p align="center">
  <a href="media/variants/triangular-pivot/triangular-pivot.mp4"><img src="media/variants/triangular-pivot/preview.gif" alt="Animated excerpt showing the triangular-pivot device during actuation" width="320"></a>
</p>

[Watch the full triangular-pivot video](media/variants/triangular-pivot/triangular-pivot.mp4) · Preview: first 12 seconds, original speed.

<!-- Optional native GitHub video player: upload media/variants/triangular-pivot/triangular-pivot.mp4 and paste its generated asset URL on a separate line here. -->

### Folded tethers

Folded tethers add support while retaining compliance through long, narrow flexure legs. Their position relative to the pivot matters: a tether farther from the pivot moves more for the same lever rotation and imposes a larger load on the actuator. The nominal design used two folded tethers attached **150 µm** from the pivot.

<table>
  <tr>
    <td align="center"><img src="media/variants/folded-tethers/support-overview.webp" alt="Microscope photograph of folded supports around the lever" width="285"></td>
    <td align="center"><img src="media/variants/folded-tethers/support-closeup.webp" alt="Second microscope view of the folded support and pivot region" width="285"></td>
  </tr>
  <tr>
    <td align="center">Folded support arrangement</td>
    <td align="center">Pivot and tether details</td>
  </tr>
</table>

## Essential calculations

The full derivations are available in the [project report](docs/project-report.pdf). The key relationships explain the conversion from electrical input to amplified motion and the effect of support stiffness.

### Heating and thermal expansion

$$
P=\frac{V^2}{R},\qquad \Delta T\approx P R_{\mathrm{th}},\qquad \Delta L\approx\alpha L\Delta T
$$

These are simplified steady-state relationships, using the resistance and thermal resistance of the modeled element or network consistently. The chevron geometry converts beam elongation into shuttle displacement. Temperature-dependent material properties and heat loss influence the actual motion.

### Amplification under mechanical loading

$$
x_{\mathrm{out}}\approx
\frac{L_{\mathrm{out}}}{L_{\mathrm{in}}}
x_{\mathrm{free}}
\frac{k_{\mathrm{act}}}{k_{\mathrm{act}}+k_{\mathrm{load}}}
$$

Here, the support stiffness is reflected to the actuator input point. The **12:1** arm ratio amplifies movement, while the pivot and tethers reduce the available shuttle stroke. At **6.5 V**, the report's model predicted approximately **69.9 µm** at the lever tip; the measured value was **38.5 µm**.

### Natural frequency

$$
f_n\approx\frac{1}{2\pi}\sqrt{\frac{k_{\mathrm{eff}}}{m_{\mathrm{eff}}}}
$$

Effective stiffness and mass must correspond to the mode being considered. This relationship guided the out-of-plane frequency assessment; detailed beam-stiffness derivations remain in the report.

## Experimental results and lessons learned

### Test setup and measured displacement

Probes connected the voltage supply to the chip pads, and motion was observed through a microscope. Lever-tip displacement was estimated using the patterned reference scale.

<p align="center">
  <img src="media/testing/microscope-probe-setup.webp" alt="Chip contacted by electrical probes beneath the microscope" width="420">
</p>

| Device / condition | Voltage | Displacement | Interpretation |
|---|---:|---:|---|
| Main design, analytical prediction | **6.5 V** | **≈69.9 µm** | Simplified model result |
| Main design, measured after freeing the lever | **6.5 V** | **≈38.5 µm** | Exceeded the 30 µm target |
| Main design, maximum observed travel | **10.8 V** | **≈119 µm** | Further motion was blocked by a tether anchor |
| Opposing straight-pivot variant reported in the study | Exact test voltage not specified | **≈87.5 µm maximum** | Different support geometry |
| Triangular-pivot variant reported in the study | Exact test voltage not specified | **≈98 µm maximum** | Different support geometry |

The last two values come from the report's variant tests; the supplied clips illustrate their motion and do not establish the voltage of those maximum-displacement measurements.

The difference between predicted and measured displacement was attributed to modeling limitations, including temperature-dependent electrical resistance and geometry-dependent mechanical stiffness. These explanations were not individually isolated by the measurements.

### Stuck levers and release reliability

One of the larger levers was initially stuck to the substrate. Probe tips were used to mechanically free it, after which actuation was demonstrated. Incomplete oxide removal can leave a structure attached; a released structure can also adhere after contacting the substrate. The observations did not conclusively separate these causes.

Mechanical freeing was delicate: the report records two other levers breaking during attempts. This made **release-hole access, local out-of-plane stiffness and support placement** important design lessons. Additional tip support or a shorter lever could improve release reliability and resistance to adhesion, while reducing amplification or increasing the load on the actuator.

### Travel and thermal limits

The main design reached a **geometric travel limit at 10.8 V**. Separately, the report observed overheating and beam failure near **15 V** in the tested variants. The 15 V specification was a design ceiling, rather than a demonstrated continuous operating rating. No formal cycle-life or endurance test is reported.

Several variants successfully produced substantial motion, and the main device exceeded its displacement target below the voltage limit. The experiments also showed where better release access, support geometry and mechanical modeling could improve the design.

## Files, tools and credits

| Location | Contents |
|---|---|
| `media/layout/` | CleWin layout screenshot |
| `media/fabrication/` | Sample box and fabricated-chip photographs |
| `media/actuator/` | Chevron and shuttle close-up |
| `media/testing/` | Microscope and probe setup |
| `media/variants/` | Support-geometry photographs, full-length videos and animated excerpts |
| [Project report](docs/project-report.pdf) | Complete team report, including calculations and the separate accelerometer study |
| [SOI process document](docs/soi-process-document.pdf) | Fabrication sequence and design rules |
| [Media index](MEDIA_INDEX.md) | Original filenames, organization and preview timings |

**Tools and methods:** CleWin mask layout, analytical thermal and beam models, and microscope/probe testing. This documentation package contains the layout screenshot; native mask-design files are not included.

**Project team:** Daan Rorije, Simon Timotei Tofan and Minseo Kim. This README focuses on the thermal-actuator part of the joint University of Twente MEMS project.
