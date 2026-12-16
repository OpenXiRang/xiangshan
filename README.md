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
  <li>Full <code>XSTop</code> split Verilator C++ compilation hits <code>9,688 MB</code> RSS under 11 GiB host RAM and was aborted by watchdog, so <code>ip.yaml</code> remains <code>maturity: planned</code>.</li>
</ul>

<h3>License</h3>
<p>Wrapper files are licensed under <code>MIT OR Apache-2.0 OR MulanPSL-2.0</code>; upstream <code>third_party/xiangshan</code> is licensed under <code>MulanPSL-2.0</code>.</p>
