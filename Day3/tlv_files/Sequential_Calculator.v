\m5_TLV_version 1d: tl-x.org
\m5
   
   // ============================================
   // Welcome, new visitors! Try the "Learn" menu.
   // ============================================
   
   //use(m5-1.0)   /// uncomment to use M5 macro library.
\SV
   // Macro providing required top-level module definition, random
   // stimulus support, and Verilator config.
   m5_makerchip_module   // (Expanded in Nav-TLV pane.)
\TLV
   // Connect SV inputs to TLV pipesignals.
   $reset = *reset;
   
   
  
   $val1[31:0] = >>1$out;
   
  
   $sum[31:0]  = $val1 + $val2;
   $diff[31:0] = $val1 - $val2;
   $prod[31:0] = $val1 * $val2;
   // If $val2 is 0, just output $val1 to avoid undefined 'X' states
   $quot[31:0] = ($val2 == 32'b0) ? $val1 : ($val1 / $val2);
   
   
   $out[31:0] = $reset ? 32'b0 :
                ($op[1:0] == 2'b00) ? $sum :
                ($op[1:0] == 2'b01) ? $diff :
                ($op[1:0] == 2'b10) ? $prod :
                                      $quot;
   
   // Assert these to end simulation (before the cycle limit).
   *passed = *cyc_cnt > 40;
   *failed = 1'b0;
\SV
   endmodule
