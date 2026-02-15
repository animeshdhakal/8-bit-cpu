library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ProgramCounter is
  port (
    Clock : in std_logic;
    Reset : in std_logic;
    Enable : in std_logic;
    OutputEnable : in std_logic;
    Load : in std_logic;
    Input : in std_logic_vector(3 downto 0);
    Output : out std_logic_vector(3 downto 0)
  );
end entity;


architecture Behavioral of ProgramCounter is
  signal Count : unsigned(3 downto 0) := (others => '0');
begin
  process(Clock, Reset) is
  begin
    if Reset = '1' then
      Count <= (others => '0');
    elsif rising_edge(Clock) then
      if Load = '1' then
        Count <= unsigned(Input);
      elsif Enable = '1' then
        Count <= Count + 1;
      end if;
    end if;
  end process;

  Output <= std_logic_vector(Count) when OutputEnable = '1' else (others => 'Z');
end architecture;
