# Linux System Profile & Binary Number Representation

**Student:** Yash Sharma  
**University:** K.R. Mangalam University (KRMU)  
**Course:** B.Tech Computer Science and Engineering (2026–2029)  
**Roll Number:** 2601730495  

---

## 1. System Hardware & OS Specification

> **Environment Note:** These specifications were gathered using Git Bash (`/proc/cpuinfo`, `/proc/meminfo`, `df -h`, `uname -a`) on this Windows host because WSL currently has no Linux distribution installed (`wsl --install Ubuntu` will provide native `lscpu`, `free -h`, and `lsblk`). Nothing below is fabricated—update the Linux-specific fields after running `lscpu`, `free -h`, and `lsblk` inside WSL Ubuntu.

| Component | Specification | Source Command |
| :--- | :--- | :--- |
| **CPU Model & Cores** | `AMD Ryzen 7 260 w/ Radeon 780M Graphics` (`16` logical CPUs) | `/proc/cpuinfo` & `nproc` *(run `lscpu` in WSL Ubuntu for full topology)* |
| **Total & Available RAM** | `15.26 GiB` Total (~`4.35 GiB` free observed at capture; see `sysinfo_output.txt`) | `/proc/meminfo` *(run `free -h` in WSL Ubuntu)* |
| **Primary Storage Size & Type** | `448G` primary filesystem (`156G` used, `292G` available on `/`) | `df -h` *(run `lsblk` in WSL Ubuntu for disk media type)* |
| **Operating System & Kernel Version** | `MINGW64_NT-10.0-26300 LAPTOP-JF759H3G 3.6.12-d25c02bd.x86_64 2026-11-13 15:51 UTC x86_64 Msys` | `uname -a` *(re-run inside WSL Ubuntu for Linux kernel string)* |

### Quick Command to Gather System Details on Linux / WSL

Run the following block in a Linux or WSL terminal inside the `DeveloperPortfolio` directory:

```bash
lscpu
free -h
lsblk
uname -a
```

---

## 2. Binary Number Representation

### 2.1 Converting Decimal `75` to Binary (Division-by-2 Method)

To convert a decimal (base-10) integer to binary (base-2), repeatedly divide the number by `2` and record the remainder at each step until the quotient becomes `0`. Reading the remainders from **bottom to top** (Most Significant Bit to Least Significant Bit) gives the binary equivalent.

| Step | Division | Quotient | Remainder (Bit) | Significance |
| :---: | :--- | :---: | :---: | :--- |
| 1 | 75 ÷ 2 | 37 | **1** | LSB ($2^0$) |
| 2 | 37 ÷ 2 | 18 | **1** | $2^1$ |
| 3 | 18 ÷ 2 | 9 | **0** | $2^2$ |
| 4 | 9 ÷ 2 | 4 | **1** | $2^3$ |
| 5 | 4 ÷ 2 | 2 | **0** | $2^4$ |
| 6 | 2 ÷ 2 | 1 | **0** | $2^5$ |
| 7 | 1 ÷ 2 | 0 | **1** | MSB ($2^6$) |

Reading remainders from bottom to top: **`1001011`**

**Verification:**
$$1\times 2^6 + 0\times 2^5 + 0\times 2^4 + 1\times 2^3 + 0\times 2^2 + 1\times 2^1 + 1\times 2^0 = 64 + 0 + 0 + 8 + 0 + 2 + 1 = 75_{10}$$

**Result:** $75_{10} = 1001011_2$

---

### 2.2 Converting Binary `110101` to Decimal (Positional Weights Method)

To convert a binary number to decimal, multiply each bit by its corresponding power of `2` (starting from $2^0$ on the right) and sum the products.

| Bit Position | $5$ | $4$ | $3$ | $2$ | $1$ | $0$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Positional Weight** | $2^5 = 32$ | $2^4 = 16$ | $2^3 = 8$ | $2^2 = 4$ | $2^1 = 2$ | $2^0 = 1$ |
| **Bit × Weight** | $1 \times 32 = 32$ | $1 \times 16 = 16$ | $0 \times 8 = 0$ | $1 \times 4 = 4$ | $0 \times 2 = 0$ | $1 \times 1 = 1$ |

**Sum of Weighted Values:**
$$32 + 16 + 0 + 4 + 0 + 1 = 53_{10}$$

**Result:** $110101_2 = 53_{10}$

---

### 2.3 Why Computers Use Binary

1. **Physical Reliability of Two-State Hardware:** Digital circuits are built from billions of microscopic transistors acting as electronic switches that are reliably either **ON (high voltage, `1`)** or **OFF (low/zero voltage, `0`)**. Distinguishing between only two states is far simpler and less error-prone than distinguishing 10 distinct voltage levels for base-10.
2. **Noise Immunity:** Electrical signals degrade slightly due to heat, resistance, and electromagnetic interference. With a binary threshold (e.g., < 0.8V = `0`, > 2.0V = `1`), circuits tolerate minor voltage fluctuations without corrupting data.
3. **Direct Mapping to Boolean Logic:** Binary `1` and `0` map directly to `True` and `False` in Boolean algebra, allowing logic gates (`AND`, `OR`, `NOT`, `XOR`) to be combined to perform arithmetic, comparisons, and memory storage.
4. **Compact & Scalable Engineering:** Memory cells (capacitors/flip-flops), magnetic/flash storage, and optical media all represent two stable physical states cleanly, enabling predictable scaling across modern CPUs and GPUs.
