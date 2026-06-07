library ieee;
use ieee.std_logic_1164.all;

entity somador_completo_tb is

end entity somador_completo_tb;

architecture tb of somador_completo_tb is

	signal A: std_logic;
	signal B: std_logic;
	signal CIN: std_logic;
	signal SUM: std_logic;
	signal COUT: std_logic;
	begin
	uut:entity work.somador_completo port map( a => A, b => B, cin => CIN, sum => SUM, cout => COUT);
	process
		begin
			A <= '0'; B <= '0'; CIN <= '0';
			wait for 100 ps;
			A <= '0'; B <= '0'; CIN <= '1';
			wait for 100 ps;
			A <= '0'; B <= '1'; CIN <= '1';
			wait for 100 ps;
			A <= '1'; B <= '0'; CIN <= '0';
			wait for 100 ps;
			A <= '1'; B <= '0'; CIN <= '1';
			wait for 100 ps;
			A <= '1'; B <= '1'; CIN <= '0';
			wait for 100 ps;
			A <= '1'; B <= '1'; CIN <= '1';
			wait for 100 ps;
			wait;
		end process;
	end architecture tb;