library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity DataRegister is
  port (
    Clock : in std_logic;
    Reset : in std_logic;
    OutputEnable : in std_logic;
    Load : in std_logic;
    Input : in std_logic_vector(7 downto 0);
    Output : out std_logic_vector(7 downto 0);
    OutputALU : out std_logic_vector(7 downto 0)
  );
end entity;


architecture Behavioral of DataRegister is
  signal StoredValue: std_logic_vector(7 downto 0) := (others => '0');
begin
  process(Clock, Reset) is
  begin
    if Reset = '1' then
      StoredValue <= (others => '0');
    elsif rising_edge(Clock) then
      if Load = '1' then
        report "Stored Value" & to_hstring(StoredValue);
        StoredValue <= Input;
      end if;
    end if;
  end process;


  Output <= StoredValue when OutputEnable = '1' else (others => 'Z');
  OutputALU <= StoredValue;
end architecture;
