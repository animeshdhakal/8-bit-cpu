library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity InstructionRegister is
  port (
    Clock : in std_logic;
    Reset : in std_logic;
    Load : in std_logic;
    Input : in std_logic_vector(7 downto 0);
    OutputCU: out std_logic_vector(3 downto 0);
    OutputEnable : in std_logic;
    Output : out std_logic_vector(7 downto 0)
  );
end entity;


architecture Behavioral of InstructionRegister is
  signal StoredValue: std_logic_vector(7 downto 0) := (others => '0');
begin
  process(Clock, Reset) is
  begin
    if Reset = '1' then
      StoredValue <= (others => '0');
    elsif rising_edge(Clock) then
      if Load = '1' then
        StoredValue <= Input;
      end if;
    end if;
  end process;


  Output <= StoredValue when OutputEnable = '1' else (others => 'Z');
  OutputCU <= StoredValue(7 downto 4);
end architecture;
