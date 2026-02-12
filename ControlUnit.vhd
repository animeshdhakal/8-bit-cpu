library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ControlUnit is
  port (
    Clock : in std_logic;
    Reset : in std_logic;
    Instruction: in std_logic_vector(3 downto 0);
    ControlSignal : out std_logic_vector(15 downto 0)
  );
end entity;

architecture Behavioral of ControlUnit is
  signal Count : unsigned(3 downto 0) := (others => '0');
begin

  process(Clock, Reset) is
  begin
    if Reset = '1' then
      Count <= (others => '0');
    elsif rising_edge(Clock) then
      if Count = "1010" then
        Count <= (others => '0');
      elsif then
        Count <= Count + 1;
      end if;
    end if;

  end process;

end architecture;

