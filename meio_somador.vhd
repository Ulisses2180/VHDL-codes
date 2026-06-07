library ieee;
use ieee.std_logic_1164.all;

entity meio_somador is
port (

		a,b: in std_logic;
		sum, carry: out std_logic
	);
end entity meio_somador;

architecture bhv of meio_somador is
begin

	sum <= a xor b;
	
	carry <= b and a;
	
	end architecture bhv;