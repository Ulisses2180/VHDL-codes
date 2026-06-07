library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all; --conversão de inteiro para vetor de bits

entity lab07_tb is

end entity lab07_tb;

architecture tb of lab07_tb is

	signal vetor_e: std_logic_vector(2 downto 0);
	signal vetor_s7: std_logic_vector(0 to 6);
	signal vetor_s5: std_logic_vector(0 to 6);
	signal vetor_s3: std_logic_vector(0 to 6);
	signal vetor_s1: std_logic_vector(0 to 6);
				
	begin
	uut: entity work.lab07 port map( SW => vetor_e, hex7 => vetor_s7, hex5 => vetor_s5, hex3 => vetor_s3, hex1 => vetor_s1);
	process
		begin
			for i in 0 to 7 loop
				-- convertemos o inteiro 'i' para um vetor de 3 bits
				vetor_e <= std_logic_vector(to_unsigned(i,3));
				wait for 100 ps;
			end loop;
			wait;
		end process;
	end architecture tb;


