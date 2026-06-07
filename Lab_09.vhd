library ieee;
use ieee.std_logic_1164.all;

entity lab_09 is
		port(
		
		sw: in std_logic_vector (4 downto 0);
		
		hex1: out std_logic_vector (6 downto 0);
		
		CLOCK_50: IN STD_LOGIC
		
		);
end lab_09;

architecture bhv of lab_09 is
		signal VALOR: std_logic_vector (3 downto 0);
		signal enable: std_logic;
		
		begin
		
			enable <= sw(4);
			
			process (CLOCK_50)
			begin
			if CLOCK_50'EVENT AND CLOCK_50 = '1' then
				if enable ='1' then
				VALOR <= sw( 3 downto 0);
				end if;
			end if;
			end process;
			
		with valor select
			HEX1 <=	"1000000" when "0000",
						"1111001" when "0001",
						"0100100" when "0010",
						"0110000" when "0011",
						"0011001" when "0100",
						"0010010" when "0101",
						"0000010" when "0110",
						"1111000" when "0111",
						"0000000" when "1000",
						"0011000" when "1001",
						"0001000" when "1010",
						"0000011" when "1011",
						"1000110" when "1100",
						"0100001" when "1101",
						"0000110" when "1110",
						"0001110" when "1111",
						"1111111" when others;
						
end bhv;
			

		
		
		