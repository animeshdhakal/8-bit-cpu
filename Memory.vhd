library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Memory is
  port (
    Clock : in std_logic;
    OutputEnable : in std_logic;
    Load : in std_logic;
    AddressInput: in std_logic_vector(3 downto 0);
    DataInput : in std_logic_vector(7 downto 0);
    Output: out std_logic_vector(7 downto 0);
  );
end entity;


architecture Behavioral of Memory is
  type MemoryType is array(0 to 15) of std_logic_vector(7 downto 0);
  signal MemoryValue : MemoryType := (others => (others => '1'));
begin
  process(Clock) is
  begin
    if rising_edge(Clock) then
      if Load = '1' then
        MemoryValue(to_integer(unsigned(AddressInput))) <= DataInput;
      end if;
    end if;

  end process;

  Output<= MemoryValue(to_integer(unsigned(AddressInput))) when OutputEnable = '1' else (others => '0');

end architecture;
