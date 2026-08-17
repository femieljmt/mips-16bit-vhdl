LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
-- fpga4student.com: FPGA projects, Verilog projects, VHDL projects
-- VHDL project: VHDL code for single-cycle MIPS Processor
-- VHDL testbench code for single-cycle MIPS Processor
-- Femiel JM T - 14S22002
ENTITY tb_MIPS_VHDL IS
END tb_MIPS_VHDL;
 
ARCHITECTURE behavior OF tb_MIPS_VHDL IS 
    -- Component Declaration for the single-cycle MIPS Processor in VHDL
    COMPONENT MIPS_VHDL
    PORT(
         clk : IN  std_logic;
         reset : IN  std_logic;
         pc_out : OUT  std_logic_vector(15 downto 0);
         alu_result : OUT  std_logic_vector(15 downto 0)
        );
    END COMPONENT;
   --Inputs
   signal clk : std_logic := '0';
   signal reset : std_logic := '0';
   signal simulation_done : boolean := false;
   --Outputs
   signal pc_out : std_logic_vector(15 downto 0);
   signal alu_result : std_logic_vector(15 downto 0);
   -- Clock period definitions
   constant clk_period : time := 10 ns;
BEGIN
 -- Instantiate the for the single-cycle MIPS Processor in VHDL
   uut: MIPS_VHDL PORT MAP (
          clk => clk,
          reset => reset,
          pc_out => pc_out,
          alu_result => alu_result
        );

   -- Clock process definitions
   clk_process :process
   begin
      while not simulation_done loop
         clk <= '0';
         wait for clk_period/2;
         clk <= '1';
         wait for clk_period/2;
      end loop;
      wait;
   end process;
   -- Stimulus process
   stim_proc: process
   begin  
      reset <= '1';
      wait for clk_period*2;
      reset <= '0';

      -- Instruksi pertama (LW) harus membawa PC dari 0 ke 2.
      wait until rising_edge(clk);
      wait for 1 ns;
      assert pc_out = x"0002"
         report "FAIL: PC tidak berpindah dari 0 ke 2 setelah LW"
         severity error;

      -- Program ROM melakukan loop sampai register penghitung mencapai 11,
      -- lalu BEQ melompat ke alamat byte 12 (x000C).
      for cycle in 1 to 70 loop
         wait until rising_edge(clk);
         wait for 1 ns;
         assert pc_out(0) = '0'
            report "FAIL: PC harus selalu sejajar pada alamat genap"
            severity error;
         exit when pc_out = x"000C";
      end loop;

      assert pc_out = x"000C"
         report "FAIL: program tidak mencapai alamat Skip x000C dalam 70 siklus"
         severity error;
      assert alu_result = x"0000"
         report "FAIL: hasil ALU pada instruksi kosong di alamat x000C bukan nol"
         severity error;

      simulation_done <= true;
      wait;
   end process;

   timeout_proc: process
   begin
      wait for 2 us;
      assert simulation_done
         report "FAIL: simulasi melewati batas waktu 2 us"
         severity failure;
      wait;
   end process;

END;
