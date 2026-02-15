library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ControlUnit is
  port (
    Clock : in std_logic;
    Reset : in std_logic;
    Instruction: in std_logic_vector(3 downto 0);
    ControlSignal : out std_logic_vector(16 downto 0)
  );
end entity;

architecture Behavioral of ControlUnit is
  signal Count : unsigned(2 downto 0) := (others => '0');
begin

  process(Clock, Reset) is
  begin
    if Reset = '1' then
      Count <= (others => '0');
    elsif rising_edge(Clock) then
      if Count = "101" then
        Count <= "001";
      else
        Count <= Count + 1;
      end if;
    end if;

  end process;

  -- Grouping in a nibble so it will easier to understand
  -- SUM (16)
  -- HLT (15) - OUT_IN (14) - OUT_OUT (13) - ALU_OUT (12)
  -- PC_EN (11) - PC_IN (10) - PC_OUT (9) - MAR_IN (8)
  -- RAM_IN (7) - RAM_OUT (6) - A_IN (5) - A_OUT (4)
  -- B_IN (3) - B_OUT (2) - INS_IN (1) - INS_OUT (0)

  ControlSignal <= "0" & "0000" & "0011" & "0000" & "0000" when Count = "001" else -- T1: MAR <- PC
                   "0" & "0000" & "1000" & "0100" & "0010" when Count = "010" else -- T2: IR <- RAM[MAR], PC++

                  -- LDA - 0001
                  "0" & "0000" & "0001" & "0000" & "0001" when Count = "011" and Instruction = "0001" else -- T3: MAR <- IR[3:0]
                  "0" & "0000" & "0000" & "0110" & "0000" when Count = "100" and Instruction = "0001" else -- T4: A <- RAM[MAR]

                  -- ADD - 0010
                  "0" & "0000" & "0001" & "0000" & "0001" when Count = "011" and Instruction = "0010" else -- T3: MAR <- IR[3:0]
                  "0" & "0000" & "0000" & "0100" & "1000" when Count = "100" and Instruction = "0010" else -- T4: B <- RAM[MAR]
                  "1" & "0001" & "0000" & "0010" & "0000" when Count = "101" and Instruction = "0010" else -- T5: A <- A + B

                  -- SUB - 0011
                  "0" & "0000" & "0001" & "0000" & "0001" when Count = "011" and Instruction = "0011" else -- T3: MAR <- IR[3:0]
                  "0" & "0000" & "0000" & "0100" & "1000" when Count = "100" and Instruction = "0011" else -- T4: B <- RAM[MAR]
                  "0" & "0001" & "0000" & "0010" & "0000" when Count = "101" and Instruction = "0011" else -- T5: A <- A - B

                  -- OUT - 1110
                  "0" & "0100" & "0000" & "0001" & "0000" when Count = "011" and Instruction = "1110" else -- T3: OUT <- A

                  -- HLT - 1111
                  "0" & "1000" & "0000" & "0000" & "0000" when Count = "011" and Instruction = "1111" else -- T3: HLT

                  "00000000000000000";

                   

end architecture;

