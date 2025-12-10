

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity add_sub_2dly is
    generic (
       N : integer := 42;
       init : integer := 0 
    );
    port (
        ce     : in  std_logic;
        clk    : in  std_logic;
        addsub : in  std_logic;              
        A      : in  std_logic_vector(N-1 downto 0);
        B      : in  std_logic_vector(N-1 downto 0);
         
        S      : out std_logic_vector(N downto 0)
       
    );
end entity;

architecture rtl of add_sub_2dly is
    signal A_r, B_r : signed(N downto 0);
    signal addsub_r : std_logic;
    signal sum_r : signed(N downto 0);
    signal out_r    : signed(N downto 0);
begin

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            
            A_r      <= resize(signed(A), N+1);
            B_r      <= resize(signed(B), N+1);
            addsub_r <= addsub;

            
            if addsub_r = '0' then
                sum_r <= A_r + B_r;
            else
                sum_r <= A_r - B_r;
            end if;

            
        end if;
    end if;
end process;

S <= std_logic_vector(sum_r);
end architecture;