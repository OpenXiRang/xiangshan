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

<h3>License</h3>
<p>Wrapper files are licensed under <code>MIT OR Apache-2.0 OR MulanPSL-2.0</code>; upstream <code>third_party/xiangshan</code> is licensed under <code>MulanPSL-2.0</code>.</p>
