library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity my_acc is
generic (
        N : integer := 15
);
    Port (
        CLK  : in  STD_LOGIC;
        CE   : in  STD_LOGIC;
        SCLR : in  STD_LOGIC; -- synchronous reset
        B    : in  STD_LOGIC_VECTOR(N-1 downto 0); -- unsigned input
        Q    : out STD_LOGIC_VECTOR(N-1 downto 0)  -- output (2 cycle latency)
    );
end my_acc;

architecture Behavioral of my_acc is

    signal acc_reg1 : unsigned(N-1 downto 0) := (others => '0'); -- accumulator register
    signal acc_reg2 : unsigned(N-1 downto 0) := (others => '0'); -- latency register (cycle 2)

begin

    process(CLK)
    begin
        if rising_edge(CLK) then

            if SCLR = '1' then
                acc_reg2 <= (others => '0');
                acc_reg1 <= (others => '0');
            elsif CE = '1' then
                acc_reg1 <= acc_reg1 + unsigned(B);
                acc_reg2 <= acc_reg1;
            end if;

            

        end if;
    end process;

    Q <= std_logic_vector(acc_reg2);

end Behavioral;
