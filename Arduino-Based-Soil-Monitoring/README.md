# Smart Soil Monitoring System

A microcontroller-based plant and soil monitoring project developed for the **Microprocessor and Embedded Systems (EEE 4103)** course at American International University-Bangladesh (AIUB), Spring 2025–2026, Section V, Group 6.

## Project overview

The project explores soil-moisture-based plant care using a NodeMCU ESP8266 as the controller. A resistive soil-moisture sensor provides an analog input. The controller maps the sensor reading to a relative moisture percentage and applies threshold-based control logic. An I2C 16×2 LCD is described in the report for local status display. The presentation also documents a wider smart-plant monitoring concept using environmental sensing and the Blynk IoT dashboard.

## Main components documented

- NodeMCU ESP8266 microcontroller
- Resistive soil-moisture sensor
- 16×2 I2C LCD display
- Servo motor / actuator arrangement
- Relay and mini water pump are discussed in the report as the intended irrigation arrangement; the report notes that the relay and pump were replaced by a servo motor in the demonstrated setup because a suitable 3.3 V relay module was unavailable
- DHT11 and PIR sensors appear in the presentation's smart-plant system architecture
- Blynk IoT dashboard shown in the presentation

## Working principle

1. The soil-moisture sensor measures the soil condition and sends an analog signal to the NodeMCU A0 input.
2. The ESP8266 reads the ADC value and maps it to a relative moisture percentage.
3. The control logic compares the reading with a configured moisture threshold.
4. The output/actuator state is changed according to the threshold, and the system status is displayed.

Refer to the project report for the detailed methodology, component list, experimental discussion, limitations, and references.

## Repository contents

```text
Arduino-Based-Soil-Monitoring/
├── Documentation/
│   └── Smart_Soil_Monitoring_System_Report.docx
├── Presentation/
│   └── Smart_Plant_Monitoring_System_Presentation.pptx
├── Media/
│   ├── Block_Diagram.jpeg
│   ├── Proteus_Circuit_Simulation.png
│   ├── Hardware_Prototype.jpeg
│   └── Blynk_IoT_Dashboard.png
└── README.md
```

## Design files and source code availability

The supplied materials include the report, presentation, and the images embedded in the presentation. A separate editable circuit-design source file (such as a Fritzing `.fzz` file), Proteus project file, and Arduino/NodeMCU source-code file were **not included** in the supplied ZIP. The circuit and code are therefore not presented here as downloadable editable source files.

## Notes

The report and presentation describe related but not perfectly identical system configurations. This README preserves the distinction: the report describes the NodeMCU soil-moisture control system and notes the servo substitution, while the presentation includes additional DHT11/PIR sensing and a Blynk dashboard. Please consult both original documents for their respective details.

## Academic project

Department of Electrical and Electronic Engineering, Faculty of Engineering, American International University-Bangladesh (AIUB).
