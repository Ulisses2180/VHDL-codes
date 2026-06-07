library ieee;
use ieee.std_logic_1164.all;

entity meio_somador_tb is

end entity meio_somador_tb;

architecture tb of meio_somador_tb is

	signal A: std_logic;
	signal B: std_logic;
	signal SUM: std_logic;
	signal CARRY: std_logic;
	begin
	uut:entity work.meio_somador port map( a => A, b => B, sum => SUM, carry => CARRY);
	process
		begin
			A <= '0'; B <= '0';
			wait for 100 ps;
			A <= '0'; B <= '1';
			wait for 100 ps;
			A <= '1'; B <= '0';
			wait for 100 ps;
			A <= '1'; B <= '1';
			wait for 100 ps;
			wait;
		end process;
	end architecture tb;