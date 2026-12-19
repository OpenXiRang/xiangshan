<div align="center">
  <h1>xiangshan</h1>
  <p><strong>OpenXiangShan Kunminghu RV64 Processor (Chisel Black-Box)</strong></p>
  <p>Part of the OpenXiRang hardware ecosystem · Managed by XiRang</p>
</div>

<hr>

<h3>Overview</h3>
<p>Wraps upstream <code>OpenXiangShan/XiangShan</code> (<code>third_party/xiangshan</code>) as a XiRang-managed Chisel black-box IP supporting <code>MinimalConfig</code> and <code>DefaultConfig</code>.</p>

<h3>Usage</h3>
<ul>
  <li><code>bash gen.sh</code> (generates <code>build/rtl/XSTop.sv</code> and <code>build/receipt.json</code>)</li>
  <li><code>ran check xiangshan</code></li>
</ul>


<h3>Verification Status</h3>
<ul>
  <li><code>MinimalConfig</code> elaboration + <code>firtool 1.149.0</code> (<code>210.5s</code>): emits <code>1,874</code> <code>.sv</code> files / <code>1,896</code> total files (<code>2,199,257</code> lines of SystemVerilog).</li>
  <li><code>verilator --lint-only -Wno-fatal</code> on top module <code>XSTop</code> (all <code>1,896</code> files): passed (<code>466.8s</code>).</li>
  <li>Generated datapath submodule <code>Alu</code> Verilator smoke test: passed (<code>XS_ALU_SMOKE_PASS</code>).</li>
  <li>Two-step elaboration (<code>--target chirrtl</code> + standalone <code>firtool 1.149.0</code> <code>--split-verilog</code>) emits <code>1,896</code> RTL files.</li>
  <li>Full <code>XSTop</code> Verilator 5.050 (<code>--output-split 1500 --output-split-cfuncs 40 -O0</code>, <code>8,385</code> object files linked with <code>clang++</code>/<code>g++</code> into <code>106 MB</code> binary) executes RV64I baremetal loop (sum <code>1..16 = 0x88</code>, shift/or <code>0x5a</code>, AXI4 peripheral <code>sw</code> to <code>0x40600008</code>): <code>XS_RV64_SIM_PASS cycle=3546 retired=54 addr=0x40600008 data=0x0000885a</code>.</li>
</ul>

<h3>License</h3>
<p>Wrapper files are licensed under <code>MIT OR Apache-2.0 OR MulanPSL-2.0</code>; upstream <code>third_party/xiangshan</code> is licensed under <code>MulanPSL-2.0</code>.</p>
