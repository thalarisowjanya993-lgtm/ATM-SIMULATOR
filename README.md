# ATM Simulator using Verilog HDL

## 📌 Project Overview

This project implements a simplified **ATM (Automated Teller Machine) Simulator** using Verilog HDL.

The design demonstrates how an ATM can be modeled using a **Finite State Machine (FSM)** to control different operations such as card insertion, PIN verification, balance inquiry, cash withdrawal, and deposit.

This is an educational digital design project intended to demonstrate RTL design, sequential logic, state machines, testbench verification, and simulation.

---

## 🎯 Objectives

The objectives of this project are:

* To design a simplified ATM controller using Verilog HDL.
* To implement an FSM for ATM operation.
* To verify a user PIN.
* To maintain an account balance.
* To implement balance inquiry.
* To implement cash withdrawal.
* To detect insufficient funds.
* To implement cash deposit.
* To verify the design using a testbench.
* To analyze the design using simulation waveforms.

---

## ⚙️ Features

* Card insertion detection
* PIN verification
* Balance inquiry
* Cash withdrawal
* Deposit operation
* Insufficient-funds detection
* Account balance management
* FSM-based control
* Asynchronous active-high reset
* Verilog RTL implementation
* Automated testbench
* VCD waveform generation
* GTKWave simulation support

---

## 🔐 Default Configuration

For this educational simulation, the following values are used:

```text
Correct PIN     = 1010
Initial Balance = 1000
```

The PIN is represented as a 4-bit binary value.

> **Note:** This is a simulation-only educational PIN and should not be considered a secure authentication mechanism.

---

## 🧩 Block Diagram

```text
                         ┌──────────────────────┐
                         │                      │
     Card Inserted ─────>|                      │
                         │                      │
          PIN ──────────>|                      │
                         │                      │
       PIN Enter ───────>|                      │
                         │                      │
   Balance Request ─────>|    ATM CONTROLLER    │
                         │       (FSM)          │
 Withdraw Request ──────>|                      │
                         │                      │
  Deposit Request ──────>|                      │
                         │                      │
 Transaction Amount ────>|                      │
                         │                      │
                         └──────────┬───────────┘
                                    │
                ┌───────────────────┼──────────────────┐
                │                   │                  │
                ▼                   ▼                  ▼
          PIN Verification     Balance Control    Transaction
                                                     Status
```

---

## 🔄 FSM Architecture

The ATM controller contains the following states:

```text
IDLE
  │
  │ Card inserted
  ▼
PIN_CHECK
  │
  │ Correct PIN
  ▼
MENU
 ┌──────────────┬───────────────┬──────────────┐
 ▼              ▼               ▼
BALANCE      WITHDRAW         DEPOSIT
 │              │               │
 └──────────────┴───────────────┘
                │
                ▼
               MENU
```

### State Description

| State       | Description                     |
| ----------- | ------------------------------- |
| `IDLE`      | Waits for card insertion        |
| `PIN_CHECK` | Checks the entered PIN          |
| `MENU`      | Waits for a transaction request |
| `BALANCE`   | Performs balance inquiry        |
| `WITHDRAW`  | Processes withdrawal            |
| `DEPOSIT`   | Processes deposit               |

---

## 🧠 Working Principle

### 1. Card Insertion

The system starts in the `IDLE` state.

When:

```text
card_inserted = 1
```

the controller moves to the PIN verification state.

---

### 2. PIN Verification

The user enters a 4-bit PIN.

The simulated correct PIN is:

```text
1010
```

If the entered PIN is correct:

```text
pin = 1010
```

the system moves to the main menu.

If the PIN is incorrect, the system returns to the idle state.

---

### 3. Balance Inquiry

When the balance request is activated, the current account balance is available through the `balance` output.

The initial balance is:

```text
1000
```

---

### 4. Withdrawal

When a withdrawal is requested, the requested amount is compared with the current balance.

If:

```text
transaction_amount <= balance
```

the withdrawal is accepted.

The new balance becomes:

```text
balance = balance - transaction_amount
```

If the requested amount is greater than the balance, the transaction is rejected and:

```text
insufficient_funds = 1
```

---

### 5. Deposit

When a deposit is requested:

```text
balance = balance + transaction_amount
```

The transaction is then completed.

---

## 🔌 Module Interface

### `atm_simulator`

| Signal               | Direction |   Width | Description                     |
| -------------------- | --------- | ------: | ------------------------------- |
| `clk`                | Input     |   1 bit | System clock                    |
| `reset`              | Input     |   1 bit | Active-high reset               |
| `card_inserted`      | Input     |   1 bit | Card insertion signal           |
| `pin`                | Input     |  4 bits | Entered PIN                     |
| `pin_enter`          | Input     |   1 bit | PIN confirmation                |
| `balance_request`    | Input     |   1 bit | Balance inquiry                 |
| `withdraw_request`   | Input     |   1 bit | Withdrawal request              |
| `deposit_request`    | Input     |   1 bit | Deposit request                 |
| `transaction_amount` | Input     | 16 bits | Transaction amount              |
| `pin_valid`          | Output    |   1 bit | Indicates correct PIN           |
| `transaction_done`   | Output    |   1 bit | Transaction completion          |
| `insufficient_funds` | Output    |   1 bit | Insufficient balance indication |
| `balance`            | Output    | 16 bits | Current account balance         |
| `state`              | Output    |  3 bits | Current FSM state               |

---

## 📁 Project Structure

```text
atm-simulator/
│
├── README.md
│
├── rtl/
│   └── atm_simulator.v
│
├── tb/
│   └── atm_simulator_tb.v
│
├── simulation/
│   ├── atm_simulator.vcd
│   └── waveform.png
│
└── docs/
    └── block_diagram.png
```

---

## 🛠️ Tools Used

* **Verilog HDL**
* **Icarus Verilog**
* **GTKWave**
* **Git**
* **GitHub**

---

## 🧪 Verification

The testbench verifies the following operations:

| Test | Operation            | Expected Result      |
| ---- | -------------------- | -------------------- |
| 1    | Card insertion       | PIN state entered    |
| 2    | Incorrect PIN        | Access rejected      |
| 3    | Card insertion again | PIN state entered    |
| 4    | Correct PIN          | Access granted       |
| 5    | Balance inquiry      | Balance = 1000       |
| 6    | Withdraw 200         | Balance = 800        |
| 7    | Withdraw 2000        | Transaction rejected |
| 8    | Deposit 500          | Balance = 1300       |

---

## ▶️ Simulation

### Step 1 — Compile

From the project root:

```bash
iverilog -o atm_sim rtl/atm_simulator.v tb/atm_simulator_tb.v
```

### Step 2 — Run

```bash
vvp atm_sim
```

The simulation generates:

```text
atm_simulator.vcd
```

### Step 3 — Open waveform

```bash
gtkwave atm_simulator.vcd
```

Add these signals:

```text
clk
reset
card_inserted
pin
pin_enter
balance_request
withdraw_request
deposit_request
transaction_amount
pin_valid
transaction_done
insufficient_funds
balance
state
```

Take a screenshot of the waveform and save it as:

```text
simulation/waveform.png
```

---

## 📊 Expected Simulation Results

The simulation starts with:

```text
Initial Balance = 1000
```

After a successful withdrawal of 200:

```text
1000 - 200 = 800
```

An attempted withdrawal of 2000 is rejected because:

```text
2000 > 800
```

The balance therefore remains:

```text
800
```

After depositing 500:

```text
800 + 500 = 1300
```

Final expected balance:

```text
1300
```

---

## 📈 Expected Waveform

The waveform should show the progression of the ATM FSM and transaction signals.

```text
Card       ____████________________________

PIN Enter  __________████__________________

PIN Valid  ________________████____________

Balance    ████████████████████████████████
           1000          800           1300

Withdraw   __________________████__________

Deposit    __________________________████__

Insufficient
Funds      ______________________████_______

Transaction
Done       ________________█_____█____█____
```

The exact waveform timing depends on the testbench.

---

## 🔒 Reset Behavior

When `reset = 1`, the ATM returns to a safe initial state:

```text
State              = IDLE
Balance            = 1000
PIN Valid          = 0
Transaction Done   = 0
Insufficient Funds = 0
```

---

## 🚀 Applications

The concepts demonstrated in this project are applicable to:

* ATM controllers
* Banking terminal simulations
* FSM-based transaction systems
* Digital payment controllers
* Access-control systems
* Embedded system interfaces
* Digital system design education

---

## 🔮 Future Improvements

The project can be extended with:

* Multiple user accounts
* Multiple PIN attempts with account lockout
* Card-ejection state
* Cash availability tracking
* Multiple withdrawal denominations
* Transaction history
* Seven-segment display
* LCD interface
* Keypad interface
* UART interface
* FPGA hardware implementation
* More detailed security modeling

---

## ⚠️ Educational Disclaimer

This project is a **digital simulation for educational purposes**. It does not implement a real banking system, secure authentication, encryption, or real financial transactions.

The PIN and account balance are intentionally simplified for demonstrating Verilog FSM design and simulation.

---

## 👨‍💻 Author

**Your Name**

### Project Title

**ATM Simulator using Verilog HDL**

This project demonstrates FSM-based RTL design, transaction control, functional verification, and simulation using Verilog HDL.

---

## 📜 License

This project is intended for **educational and academic purposes**.
