# IEEE 9-Bus Power System Analysis Using MATLAB Simulink

## Project Overview

This academic project models and analyzes an IEEE 9-bus power system using MATLAB Simulink. The accompanying report describes steady-state load-flow analysis and the examination of bus voltage magnitude, voltage angle, real power, and reactive power.

The Simulink model includes synchronous generators, three-phase transformers, transmission lines, dynamic loads, bus connections, and a Powergui block.

## Project Objectives

- Build an IEEE 9-bus network in MATLAB Simulink.
- Understand slack, PV, and PQ bus classifications.
- Perform steady-state load-flow analysis using the Load Flow Analyzer.
- Examine voltage magnitude, voltage angle, real power, and reactive power.
- Explore a MATLAB script that adds a three-phase fault block to the model.

## Repository Structure

```text
IEEE-9-Bus-System/
├── Model/
│   └── IEEE_9_Bus_System.slx
├── Code/
│   └── IEEE9_Fault_Analysis_Setup.m
├── Results/
│   └── screenshot.jpg
├── Documentation/
│   └── IEEE_9_Bus_Performance_Analysis_Report.pdf
└── README.md
```

## Software and Requirements

- MATLAB
- Simulink
- Simscape Electrical / Specialized Power Systems (the model uses the `powerlib` library)
- A MATLAB release compatible with the supplied `.slx` model

## How to Open the Model

1. Download or clone this repository.
2. Open MATLAB.
3. Set the Current Folder to the repository directory.
4. Open `Model/IEEE_9_Bus_System.slx`.
5. Review the accompanying report in `Documentation/`.

## Load-Flow Analysis

The supplied report describes use of the Simulink Load Flow Analyzer to obtain steady-state operating quantities for the network, including bus voltage magnitude, voltage angle, active power, and reactive power. Refer to the PDF report for the documented methodology and screenshots.

## Three-Phase Fault Setup Script

`Code/IEEE9_Fault_Analysis_Setup.m` opens the model, checks for an existing block named `Three-Phase Fault`, removes it if present, adds a Three-Phase Fault block, sets the switch times and fault/ground resistances, and saves the model.

The script specifies:
- Switch times: 0.2 s and 0.35 s
- Fault resistance: 0.001 ohm
- Ground resistance: 0.001 ohm

To use the script, first make sure the model is accessible to MATLAB and the required Simscape Electrical library is installed. The script expects the model name `IEEE_9_Bus_System` to resolve in the MATLAB path/current folder. Review the script and save a backup copy of the model before running it, because it modifies and saves the model.

## Notes

- The `.slx` file is the main Simulink model.
- The PDF is the accompanying performance analysis report.
- The provided screenshot is included as a visual reference.
- The original `.slx.autosave` file is intentionally not included; it is an autosave copy rather than the primary model file.
- The repository does not claim results beyond those documented in the supplied model and report.

## Author

Mahir Fardin Ayat
