# Perl VLSI Programming Experiments

A collection of Perl programming experiments focused on **VLSI design, semiconductor devices, EDA report automation, and interactive scripting**.

These programs were developed as practical exercises to apply Perl concepts to VLSI-oriented problems.

## Repository Structure

```text
perl-vlsi-programming/
│
├── README.md
│
├── 01-vlsi-design-parameters/
│   └── vlsi_design_parameters.pl
│
├── 02-vlsi-report-parser/
│   ├── vlsi_report_parser.pl
│   ├── utilization.rpt
│   ├── power.rpt
│   ├── timing.rpt
│   └── run.log
│
├── 03-nmos-region-analysis/
│   └── nmos_region_analysis.pl
│
└── 04-word-guessing-game/
    └── word_guessing_game.pl
```

## Experiments

### 1. VLSI Design Parameter Processing

The first program collects VLSI design parameters such as design name, technology node, logic-gate count, operating frequency, and module delays.

It demonstrates:

- User input using `<>`
- `chomp`
- Arrays
- `for` loops
- `if / elsif / else`
- Arithmetic calculations
- Hashes
- Lexical variables using `my`
- Total and average delay calculation
- Basic performance classification

The original experiment describes the goal as processing VLSI design parameters and calculating aggregate delay metrics. The cleaned version also fixes the lexical-scoping issues in the original implementation.

Run:

```bash
cd 01-vlsi-design-parameters
perl vlsi_design_parameters.pl
```

---

### 2. VLSI Report Parser and Summary Generator

This program automates the extraction of important information from VLSI tool reports.

It reads:

- `utilization.rpt`
- `power.rpt`
- `timing.rpt`
- `run.log`

It extracts:

- LUTs
- Registers
- DSPs
- BRAMs
- Dynamic Power
- Leakage Power
- Total Power
- WNS
- TNS
- `ERROR` / `FAILED` messages

The program then generates:

```text
final_report.txt
```

It also checks:

- Timing violation when WNS is negative
- Power violation when Total Power exceeds 2 W

Run:

```bash
cd 02-vlsi-report-parser
perl vlsi_report_parser.pl
```

The repository contains small sample report files so that the program can be tested immediately.

---

### 3. NMOS Operating Region and Drain Current Calculator

This experiment uses Perl subroutines to identify the operating region of an NMOS transistor and calculate its drain current.

Inputs:

- `VGS`
- `VDS`
- `VT`
- `kn`

The program identifies:

1. Cutoff
2. Linear (Triode)
3. Saturation

It uses separate subroutines for:

```text
op_reg()
cur_cal()
```

The drain-current equations follow the equations used in the original experiment.

Run:

```bash
cd 03-nmos-region-analysis
perl nmos_region_analysis.pl
```

---

### 4. VLSI Keyword Guessing Game

An interactive command-line game based on VLSI-related keywords.

Possible words include:

```text
power
layout
mosfet
verilog
routing
timing
```

The program demonstrates:

- Arrays
- Strings
- User input
- Pattern matching
- Subroutines
- Argument passing
- Conditional statements
- File generation

At the end of the game, the program generates:

```text
result.tcl
```

The TCL file contains commands to display the game result and the selected keyword.

Run:

```bash
cd 04-word-guessing-game
perl word_guessing_game.pl
```

---

## Requirements

- Perl 5 or later
- Linux, macOS, or Windows with Perl installed
- A terminal or command prompt

Check your Perl installation:

```bash
perl --version
```

No external Perl modules are required by these programs.

## Concepts Covered

This repository provides practical examples of:

- Scalar variables
- Arrays
- Hashes
- Lexical scoping
- `strict` and `warnings`
- User input
- Loops
- Conditional statements
- Subroutines
- Argument passing
- String operations
- Regular expressions
- File handling
- Report parsing
- Automated report generation
- Basic VLSI timing/power checks
- NMOS operating-region analysis
- TCL result generation

## VLSI / EDA Relevance

The experiments connect general-purpose Perl programming with common VLSI and EDA activities.

In particular, the report-parser experiment demonstrates how scripting can reduce manual effort when reviewing utilization, power, timing, and tool-log information.

The NMOS experiment connects programming with semiconductor-device fundamentals, while the keyword game demonstrates simple Perl/TCL integration in an EDA-oriented context.

## Notes on the Cleaned Versions

The programs were cleaned to improve:

- Perl syntax and readability
- Lexical scoping
- Variable declarations
- Input handling
- Error handling for file operations
- Regular-expression safety
- Maintainability
- Consistent naming and formatting

The functionality and educational objectives remain aligned with the original four experiments.

## Author

**Ujjwal Kumar**

Roll No.: `230104028`

## License

This repository is intended primarily for academic and educational use.
