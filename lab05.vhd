library ieee;
use ieee.std_logic_1164.all;

entity lab05 is
port (

	SW: in std_logic_vector (2 downto 0);
	LEDR: out std_logic_vector (1 downto 0)
	);
end entity lab05;

architecture bhv of lab05 is
begin

	LEDR(0) <= SW(0) xor SW(1) xor SW(2);
	
	LEDR(1) <= (SW(2) and (SW(0) or SW(1))) or (SW(0) and SW(1));
	
	end architecture bhv;