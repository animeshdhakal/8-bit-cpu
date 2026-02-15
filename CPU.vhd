library ieee;
use ieee.std_logic_1164.all;

entity CPU is
  port (
    Clock : std_logic;
    Reset : std_logic
  );
end entity;

architecture Behavioral of CPU is
  -- SUM (16)
  -- HLT (15) - OUT_IN (14) - OUT_OUT (13) - ALU_OUT (12)
  -- PC_EN (11) - PC_IN (10) - PC_OUT (9) - MAR_IN (8)
  -- RAM_IN (7) - RAM_OUT (6) - A_IN (5) - A_OUT (4)
  -- B_IN (3) - B_OUT (2) - INS_IN (1) - INS_OUT (0)
  signal ControlSignal : std_logic_vector(16 downto 0) := (others => '0');
  signal ALUInputA : std_logic_vector(7 downto 0);
  signal ALUInputB : std_logic_vector(7 downto 0);
  signal ALUOutputSink: std_logic_vector(7 downto 0);
  signal OutputBus: std_logic_vector(7 downto 0);
  signal RAMInput: std_logic_vector(3 downto 0);
  signal IROut: std_logic_vector(3 downto 0);

begin

  A : entity work.DataRegister port map (
    Reset => Reset,
    Clock => Clock,
    OutputEnable => ControlSignal(4),
    Load => ControlSignal(5),
    OutputALU => ALUInputA,
    Output => OutputBus,
    Input => OutputBus
  );


  B : entity work.DataRegister port map (
    Reset => Reset,
    Clock => Clock,
    OutputEnable => ControlSignal(2),
    Load => ControlSignal(3),
    OutputALU => ALUInputB,
    Output => OutputBus,
    Input => OutputBus
  );


  ALU0 : entity work.ALU port map (
    Sum => ControlSignal(16),
    InputA => ALUInputA,
    InputB => ALUInputB,
    OutputEnable => ControlSignal(12),
    Output => OutputBus,
    CarryOut => open,
    ZeroFlag => open
  );


  IR : entity work.InstructionRegister port map (
    Reset => Reset,
    Clock => Clock,
    Load => ControlSignal(1),
    OutputEnable => ControlSignal(0),
    OutputCU => IROut,
    Output => OutputBus,
    Input => OutputBus
  );


  OUTR: entity work.DataRegister port map (
    Reset => Reset,
    Clock => Clock,
    OutputEnable => ControlSignal(13),
    Load => ControlSignal(14),
    OutputALU => ALUOutputSink,
    Output => OutputBus,
    Input => OutputBus
  );


  MAR: entity work.MemoryAddressRegister port map (
    Reset => Reset,
    Clock => Clock,
    Load => ControlSignal(8),
    Output => RAMInput,
    Input => OutputBus(3 downto 0)
  );

  PC : entity work.ProgramCounter port map (
    Clock => Clock,
    Reset => Reset,
    Enable => ControlSignal(11),
    Load => ControlSignal(10),
    OutputEnable => ControlSignal(9),
    Input => OutputBus(3 downto 0),
    Output =>  OutputBus(3 downto 0)
  );

  RAM: entity work.Memory port map (
    Clock => Clock,
    Load => ControlSignal(7),
    OutputEnable => ControlSignal(6),
    AddressInput => RAMInput,
    Input => OutputBus,
    Output => OutputBus
  );

  CU : entity work.ControlUnit port map (
    Clock => Clock,
    Reset => Reset,
    Instruction => IROut,
    ControlSignal => ControlSignal
  );

end architecture;
