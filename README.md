 UART-Based Digital Locking System

A digital locking system implemented in Verilog HDL that receives a 4-byte password over UART and unlocks only when the entered password matches the stored password.

This project demonstrates RTL design, UART communication, finite state machine (FSM) implementation, modular hardware design, and simulation-driven verification.

Features

- UART Receiver (4800 baud, 8-N-1)
- Password entry over serial communication
- 32-bit password buffer
- Password comparison logic
- FSM-based control logic
- Unlock signal generation with timeout
- Modular RTL design
- Fully simulated and verified in Vivado
  


## ⚙️ Working Principle

1. UART Receiver receives serial data.
2. Each received byte is stored in the password buffer.
3. After four bytes are received, the buffer asserts `buf_done`.
4. Comparator checks the entered password against the stored password.
5. If the password matches, the unlock signal is asserted.
6. After a timeout period, the system automatically locks again.
7. The FSM clears the password buffer for the next password entry.


 Modules

1. UART Receiver
- Synchronizes asynchronous serial input
- Detects start bit
- Samples data at the center of each bit
- Generates `valid` signal after receiving one byte

2. Password Buffer
- Collects four UART bytes
- Forms a 32-bit password
- Generates `buf_done` after receiving all four bytes

3. Comparator
- Compares received password with stored password
- Generates `match` signal

4. Password FSM
- Controls password entry sequence
- Clears buffer after comparison

5. Output Controller
- Generates unlock signal
- Maintains unlock for a fixed timeout period
  

 Tools used

- Verilog HDL
- Xilinx Vivado
- Git
- GitHub
  
