library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity my_mult is
    generic (
        a_size      : integer := 8;
        b_size      : integer := 8;
        pipe_stages : integer := 2
    );
    Port (
        clk : in  std_logic;
        ce  : in  std_logic;
        a   : in  unsigned (a_size-1 downto 0);
        b   : in  unsigned (b_size-1 downto 0);
        p   : out unsigned ((a_size+b_size)-1 downto 0)
    );
end my_mult;

architecture Behavioral of my_mult is

    type pipe_array is array (0 to pipe_stages-1) of unsigned((a_size+b_size)-1 downto 0);
    signal pipe_regs : pipe_array;

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                
                pipe_regs(0) <= a * b;

                
                for i in 1 to pipe_stages-1 loop
                    pipe_regs(i) <= pipe_regs(i-1);
                end loop;
            end if;
        end if;
    end process;

    p <= pipe_regs(pipe_stages-1);

end Behavioral;
