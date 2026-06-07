Library ieee;
USE ieee.std_logic_1164.all;

entity light is
port(
	x1, x2, x3 : in std_logic;
	f1, f2 : out std_logic
);
end light;

architecture logicfunction of light is
begin
	f1 <= ((x1 or x2) and x3) or x2;
	f2 <= ((x2 or x3) and x1) or (not x1 and x2);
	end logicfunction;
	