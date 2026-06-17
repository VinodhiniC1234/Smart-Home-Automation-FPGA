# 🏠 Smart Home Automation FPGA

## 📌 Project Overview

Smart Home Automation FPGA is a Verilog HDL based digital system designed to control home appliances automatically using FPGA technology.

The system monitors input conditions and controls devices such as **Light, Fan, AC, and Alarm** based on user requirements. The project demonstrates RTL design, simulation, and hardware implementation concepts.

---

## 🎯 Objectives

- Design a smart home controller using Verilog HDL
- Control multiple home appliances digitally
- Implement automation logic using FPGA
- Verify functionality through simulation
- Analyze output waveforms using GTKWave

---

## ⚙️ Features

✅ Light control  
✅ Fan control  
✅ AC control  
✅ Security alarm system  
✅ Digital logic based automation  
✅ RTL simulation support  
✅ FPGA compatible design  

---

## 🛠️ Technologies Used

- **Verilog HDL**
- **FPGA**
- **Icarus Verilog**
- **GTKWave**
- **VS Code**

---

## 📂 Project Structure

```text
Smart-Home-Automation-FPGA
│
├── src
│   └── smart_home.v
│
├── testbench
│   └── smart_home_tb.v
│
├── simulation
│   └── output.txt
│
├── waveform
│   └── smart_home.vcd
│
├── README.md
│
└── LICENSE
```

---

## 🔌 Inputs

| Input | Description |
|---|---|
| clk | Clock signal |
| reset | System reset |
| motion_sensor | Detects human presence |
| temp_sensor | Temperature input |
| security_sensor | Security monitoring |

---

## 💡 Outputs

| Output | Description |
|---|---|
| light_on | Controls light |
| fan_on | Controls fan |
| ac_on | Controls AC |
| alarm | Security alarm |

---

## 🔄 Working Principle

1. The FPGA receives sensor inputs.
2. The Verilog controller processes the conditions.
3. According to the logic:
   - Light turns ON when presence is detected.
   - Fan/AC operates based on temperature conditions.
   - Alarm activates during security threats.
4. Output signals are verified using simulation waveforms.

---

## ▶️ Simulation

Compile the design:

```bash
iverilog -o smart_home smart_home.v smart_home_tb.v
```

Run simulation:

```bash
vvp smart_home
```

View waveform:

```bash
gtkwave smart_home.vcd
```

---

## 📊 Simulation Output

The waveform displays:

- Light control signal
- Fan control signal
- AC control signal
- Alarm signal

---

## 🚀 Future Enhancements

- IoT based control
- Mobile application integration
- Voice controlled automation
- Energy consumption monitoring
