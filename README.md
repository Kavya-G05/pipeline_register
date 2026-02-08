# pipeline_register (Valid/Ready Handshake)
[optoML] ASIC/RTL Design Intern task submission

This repository implements a fully synthesizable single-stage pipeline
register using standard valid/ready handshake.

## Features
- Handles backpressure correctly
- No data loss or duplication
- Supports simultaneous input and output
- Clean reset to empty state

## Interface
- in_valid / in_ready
- out_valid / out_ready

