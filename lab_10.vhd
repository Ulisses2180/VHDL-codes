library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity lab_10 is
		port(
		
		sw: in std_logic_vector (0 downto 0);
		
		hex0: out std_logic_vector (6 downto 0);
		
		key: in std_logic_vector (3 downto 0);
		
		ledr: out std_logic_vector (3 downto 0);
		
		CLOCK_50: IN STD_LOGIC
		
		);
end lab_10;

architecture bhv of lab_10 is
		signal count: std_logic_vector(3 downto 0):= "0000";
		signal enable: std_logic;
		signal button: std_logic;
		signal reset: std_logic;
		
		begin
		
			enable <= sw(0);
			
			button <= not key(3);
			
			reset <= not key(0);
			
			process (button, reset)
			begin
			if reset='1' then
				count <= "0000";
			elsif button ='1' then
					if enable = '1' then
						count <= count +1;
					end if;
			end if;
			end process;
			
			ledr(3) <= count(3);
			ledr(2) <= count(2);
			ledr(1) <= count(1);
			ledr(0) <= count(0);
		
			with count select
			HEX0 <=	"1000000" when "0000",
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
			
		