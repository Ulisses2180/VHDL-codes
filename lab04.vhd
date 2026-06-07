LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY lab04 is
port (
	
	sw: in std_logic_vector (1 downto 0);
	ledr: out std_logic_vector (0 downto 0)
	);
end entity lab04;

architecture bhv of lab04 is
begin

	LEDR(0) <= (not sw(0) and sw(1)) or (sw(0) and not sw(1));

end architecture bhv;