library ieee;
use ieee.std_logic_1164.all;

entity Testbench is
end entity;


architecture Behavioral of Testbench is
  signal Clock : std_logic;
  signal Reset : std_logic;
  signal ClockPeriod : time := 20 ns;
begin
  CPU0: entity work.CPU port map (
    Clock => Clock,
    Reset => Reset
  );

  process is
  begin
    Clock <= '0';
    wait for ClockPeriod/2;
    Clock <= '1';
    wait for ClockPeriod/2;
  end process;

  process is
  begin
    Reset <= '1';
    wait for 5 ns;
    Reset <= '0';
    wait;
  end process;
end architecture;
