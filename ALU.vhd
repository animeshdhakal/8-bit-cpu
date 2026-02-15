library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU is
  port (
    Sum : in std_logic;
    InputA : in std_logic_vector(7 downto 0);
    InputB : in std_logic_vector(7 downto 0);
    OutputEnable : in std_logic;
    Output : out std_logic_vector(7 downto 0);
    CarryOut : out std_logic;
    ZeroFlag : out std_logic
  );
end entity;


architecture Behavioral of ALU is
  signal Result: unsigned(8 downto 0) := (others => '0');
begin
  process(Sum, InputA, InputB) is
  begin
    if Sum = '1' then
      Result <= resize(unsigned(InputA), 9) + resize(unsigned(InputB), 9);
    else
      Result <= resize(unsigned(InputA), 9) - resize(unsigned(InputB), 9);
    end if;
  end process;


  Output <= std_logic_vector(Result(7 downto 0)) when OutputEnable = '1' else (others => 'Z');
  CarryOut <= std_logic(Result(8));
  ZeroFlag <= '1' when Result = 0 else '0';
end architecture;

