library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity somador_tb is

end entity somador_tb;

architecture tb of somador_tb is

	signal vetor_e: std_logic_vector(3 downto 0);
	signal vetor_s: std_logic_vector(2 downto 0);
	begin
	uut:entity work.somador port map( SW => vetor_e, LEDR => vetor_s);
	process
		begin
			for i in 0 to 15 loop
				vetor_e <= std_logic_vector(to_unsigned(i,4));
				wait for 100 ps;
			end loop;
			wait;
		end process;
	end architecture tb;