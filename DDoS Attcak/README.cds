# Windows DDoS Attack Simulator (.BAT to .EXE)

This project is a Windows Command Prompt (CMD) based DDoS Attack Simulator application featuring a classic, styled terminal interface. It prompts the user for a target IP address, sends network test packets, and filters the results into a custom status report.

The application includes an embedded automatic administrator elevation script and utilizes internal PowerShell calls for dynamic interface color routing.

---

## Interface & Design Features

* Background: Deep Blue (0x1F)
* Header: Custom large ASCII Art "DDoS" text generated using # symbols.
* Text Styling: High-contrast Magenta text on a blue background for instructions and analysis headers.
* Input Prompt: Minimalist '>>>' input indicator.

---

## Core Features

* Automatic Admin Elevation: Upon execution, the script automatically checks for privileges and prompts the Windows UAC (User Account Control) to relaunch with full Administrator rights.
* Packet Analysis: Transmits exactly 4 test packets to the specified IP address, captures the network output, and filters the packets sent, received, lost, and overall success rate.
* UTF-8 Character Support: Implements the 'chcp 65001' codepage to prevent encoding glitches across different system locales.

---

## Compilation and Deployment

### Method 1: Running as a Batch File (.bat)
1. Download the 'ddos_sim.bat' file from this repository.
2. Double-click to execute. The script will automatically request the necessary permissions.

### Method 2: Compiling to a Native Executable (.exe)
To package the script into a standalone Windows application with hidden source code:
1. Open Advanced BAT to EXE Converter (or a similar compiler).
2. Paste the source code into the editor.
3. Under Window Options, ensure the "Run as Admin (Shows UAC prompt)" option is checked.
4. Optionally load a custom .ico file for the application icon, then click "Build EXE".

---

## Technical Specifications

* Scripting Language: Windows Batch File (.bat)
* Shell Integration: Windows PowerShell (utilized for interface color formatting)
* Network Utilities: Native 'ping' and 'findstr' engines for data filtering

---

## License

This project is developed strictly for educational and simulation purposes. It is licensed under the MIT License.