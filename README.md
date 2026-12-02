# Content-Addressable Memory

An update changes one row on a rising edge. All eight comparisons run continuously. Duplicate keys can set multiple bits. Reset invalidates every row.

[Open the interactive demo](https://thinh-2149.github.io/content-addressable-memory/) · [GitHub Actions](https://github.com/Thinh-2149/content-addressable-memory/actions/workflows/verify.yml)

## Circuit

```mermaid
flowchart LR
    A["Query and write port"] --> B["Eight keys and valid bits"] --> C["Eight parallel comparators"] --> D["Match mask"]
```

## Signal interface

| Signal | Direction | Width (bits) | Meaning |
| --- | --- | --- | --- |
| `clk` | in | 1 | Rising-edge clock. |
| `reset` | in | 1 | Active-high synchronous reset. |
| `write_en`, `invalidate` | in | 1 | Update the addressed entry. Invalidation has priority. |
| `address` | in | 3 | Row to program or invalidate. |
| `key`, `query` | in | 8 | Key to store and independent search word. |
| `match_mask` | out | 8 | Bit i is high when valid row i matches the query. |

Clock and reset are synchronous to the rising edge. Apply reset for at least one rising edge before driving a transaction.

## Experiments and checks

- **Key absent.** Search for 99 in a table containing only 42. Mask 00. No valid row matched.
- **Duplicate keys.** Write 42 at rows 2 and 5. Mask 24 hex. Rows 2 and 5 matched.
- **Invalidate one copy.** Keep the second occurrence searchable. Mask 20 hex. Only row 5 matched.

The interactive controls run a JavaScript model. Open **Recorded RTL samples** to inspect captured simulator output for the deployed commit. Write key 42 into rows 2 and 5, then invalidate row 2.

## Reproduce

Install Icarus Verilog, Yosys, Node.js and Bash. From the repository root run

```sh
bash verify.sh
python3 -m http.server 8000 --directory dist
```

Open `http://localhost:8000/` to explore the locally built page. The self-checking SystemVerilog testbench stops on an incorrect result. Yosys synthesizes the top module and runs `check -assert` on its netlist. The `rtl-verification` artifact includes the VCD waveform, CSV and JSON samples, simulation and synthesis logs, and the synthesized JSON netlist. The final Actions job opens the deployed revision at 390 px, runs all three browser scenarios and validates the source link and recorded samples.
