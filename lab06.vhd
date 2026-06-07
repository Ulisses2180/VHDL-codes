library ieee;
use ieee.std_logic_1164.all;

entity lab06 is

port (

	SW: in std_logic_vector (3 downto 0);
	LEDR: out std_logic_vector (0 downto 0);
	LEDG: out std_logic_vector (7 downto 7)
	);
end entity lab06;

architecture bhv of lab06 is
	signal P1: std_logic;
begin

	P1 <= (NOT SW(0) AND SW(1) AND SW(2) AND NOT SW(3));
	
	LEDR(0) <= ((NOT SW(0) AND SW(3)) OR (SW(0) AND SW(1) AND SW(3)) OR (P1));
	
	LEDG(7) <= ((P1) OR (SW(0) AND SW(1) AND SW(3)) OR (NOT SW(1) AND SW(3)));
	
end architecture bhv;