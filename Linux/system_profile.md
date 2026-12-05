# Q1 - Linux System Profile

## Student Details
- Name: Shivam Negi
- Roll Number: 2601010235
- Course: B.Tech CSE
- University: K.R. Mangalam University

## System Specifications

| Component | Specification |
|---|---|
| CPU Model | 12th Gen Intel(R) Core(TM) i3-1215U |
| CPU Cores | 4 physical cores |
| Logical CPUs | 8 |
| Total RAM | 3.7 GiB |
| Available RAM | Approximately 3.3 GiB |
| Primary Storage | 1 TB virtual disk (/dev/sdd) |
| Storage Type | Physical SSD/HDD type not exposed by WSL2 |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |
| Architecture | x86_64 |
| Environment | Windows Subsystem for Linux 2 (WSL2) |

## Binary Number Representation

### 1. Decimal 75 to Binary

Divide the decimal number by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Read the remainders from bottom to top.

**Answer: (75)10 = (1001011)2**

### 2. Binary 110101 to Decimal

Using positional weights:

110101

= (1 x 2^5) + (1 x 2^4) + (0 x 2^3) + (1 x 2^2) + (0 x 2^1) + (1 x 2^0)

= 32 + 16 + 0 + 4 + 0 + 1

= 53

**Answer: (110101)2 = (53)10**

### 3. Why Computers Use Binary

Computers use binary because their electronic circuits can reliably represent two states, ON (1) and OFF (0), making data processing and storage efficient.

## Commands Used

- lscpu - CPU information
- free -h - Memory information
- lsblk - Storage information
- uname -a - Kernel information
- cat /etc/os-release - Operating system information
