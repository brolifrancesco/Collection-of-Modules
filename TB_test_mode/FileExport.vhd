library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;             -- per scrivere su file
use ieee.std_logic_textio.all;  -- per scrivere std_logic_vector

entity FileExport is
 generic(
	n_bit : integer := 16;
	File_name : string := "data_out.txt"
);

port (
	clk : in std_logic;
	enable : in std_logic;
	data_i : in std_logic_vector (n_bit-1 downto 0));
	
end entity;

architecture beh of FileExport is

	file f : text open write_mode is File_name;
	
    begin

        process (clk)
	       
	       variable L : line ;
	           
	           begin
	
	               if rising_edge(clk) then
                       if (enable = '1') then

                        write (L,data_i);
                        writeline(f,L);
                        end if;
                    end if;
                end process;
end architecture;