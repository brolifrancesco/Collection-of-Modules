library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comp_mult is 
    generic (
        N   : integer := 16;
        DLY : integer := 6   -- numero di cicli di delay
    );
    port (
        clk   : in  std_logic;
        dv_a  : in  std_logic;
        dv_b  : in  std_logic;
        i_A   : in  unsigned (N*2-1 downto 0);
        i_B   : in  unsigned (N*2-1 downto 0);
        o_P   : out unsigned(N*4+1 downto 0);
        o_dv  : out std_logic
    );
end comp_mult;

architecture Behavioral of comp_mult is

    signal ac, bd, ad, bc : signed (N*2-1 downto 0);
    signal result         : unsigned(N*4+1 downto 0);
    signal valid_in       : std_logic;

    -- pipeline registers
    type reg_array is array (0 to DLY-1) of unsigned(N*4+1 downto 0);
    type val_array is array (0 to DLY-1) of std_logic;

    signal pipe_data  : reg_array := (others => (others => '0'));
    signal pipe_valid : val_array := (others => '0');

begin

    -- combinatorial product
    ac <= signed(i_A(N-1 downto 0)) * signed(i_B(N-1 downto 0));
    bd <= signed(i_A(N*2-1 downto N)) * signed(i_B(N*2-1 downto N));
    ad <= signed(i_A(N-1 downto 0)) * signed(i_B(N*2-1 downto N));
    bc <= signed(i_A(N*2-1 downto N)) * signed(i_B(N-1 downto 0));

    result <= unsigned(
                 (resize(ad, N*2+1) + resize(bc, N*2+1)) & 
                 (resize(ac, N*2+1) - resize(bd, N*2+1))
              );

    valid_in <= dv_a and dv_b;

    -- pipeline process
    process(clk)
    begin
        if rising_edge(clk) then
            -- shift registers
            pipe_data(0)  <= result;
            pipe_valid(0) <= valid_in;
            for i in 1 to DLY-1 loop
                pipe_data(i)  <= pipe_data(i-1);
                pipe_valid(i) <= pipe_valid(i-1);
            end loop;
        end if;
    end process;

    -- outputs after DLY cycles
    o_P  <= pipe_data(DLY-1);
    o_dv <= pipe_valid(DLY-1);

end Behavioral;
