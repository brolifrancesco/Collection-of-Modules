library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comp_mult is
end tb_comp_mult;

architecture Behavioral of tb_comp_mult is

    constant N : integer := 16;

    signal clk    : std_logic := '0';
    signal dv_a   : std_logic := '0';
    signal dv_b   : std_logic := '0';
    signal i_A    : unsigned(N*2-1 downto 0) := (others => '0');
    signal i_B    : unsigned(N*2-1 downto 0) := (others => '0');
    signal o_P    : unsigned(N*4+1 downto 0);
    signal o_dv, o_dv_IP   : std_logic;
    signal std_A : std_logic_vector(N*2-1 downto 0);
    signal std_B : std_logic_vector(N*2-1 downto 0);
    signal std_P : std_logic_vector(79 downto 0);
    -- Clock period
    constant clk_period : time := 10 ns;

begin
    std_A <= std_logic_vector(i_A);
    std_B <= std_logic_vector(i_B);
    -- Instantiate the DUT
    DUT: entity work.comp_mult
        generic map (N => N, DLY => 9)
        port map (
            clk   => clk,
            dv_a  => dv_a,
            dv_b  => dv_b,
            i_A   => i_A,
            i_B   => i_B,
            o_P   => o_P,
            o_dv  => o_dv
        );
        -- Instantiate the DUT (Vivado IP cmpy_0)
    IP : entity work.cmpy_0
    port map (
        aclk               => clk,                -- clock
        s_axis_a_tvalid    => dv_a,               -- valid A
        s_axis_a_tdata     => std_A, -- input A (concatenato IM|RE)
        s_axis_b_tvalid    => dv_b,               -- valid B
        s_axis_b_tdata     => std_B, -- input B (concatenato IM|RE)
        m_axis_dout_tvalid => o_dv_IP,               -- output valid
        m_axis_dout_tdata  => std_P -- output product (IM|RE)
    );


    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    -- Stimulus process
    stim_proc: process
        -- Helper function to print signed numbers
        function signed_to_integer(s : signed) return integer is
        begin
            return to_integer(s);
        end function;
    begin
        wait for 25 ns;

        -- Test 1: (1 + j2) * (3 + j1)
        -- i_A = [IM, RE] = [2,1], i_B = [1,3]
        i_A <= unsigned(to_signed(2, N)) & unsigned(to_signed(1, N)); -- IM | RE
        i_B <= unsigned(to_signed(1, N)) & unsigned(to_signed(3, N)); -- IM | RE
        dv_a <= '1';
        dv_b <= '1';
        wait for clk_period;
        dv_a <= '0';
        dv_b <= '0';
        wait for 25 ns;

        report "Test 1:";
        report "o_dv = " & std_logic'image(o_dv);
        report "o_P (IM|RE) = " & integer'image(to_integer(signed(o_P(N*4+1 downto N*2+1)))) & " | " &
                                    integer'image(to_integer(signed(o_P(N*2 downto 0))));

        -- Test 2: (-2 + j5) * (4 - j3)
        i_A <= unsigned(to_signed(5, N)) & unsigned(to_signed(-2, N)); -- IM | RE
        i_B <= unsigned(to_signed(-3, N)) & unsigned(to_signed(4, N)); -- IM | RE
        dv_a <= '1';
        dv_b <= '1';
        wait for clk_period;
        dv_a <= '0';
        dv_b <= '0';
        wait for 15 ns;

        report "Test 2:";
        report "o_dv = " & std_logic'image(o_dv);
        report "o_P (IM|RE) = " & integer'image(to_integer(signed(o_P(N*4+1 downto N*2+1)))) & " | " &
                                    integer'image(to_integer(signed(o_P(N*2 downto 0))));

        -- Test 3: Zero inputs
        i_A <= (others => '0');
        i_B <= (others => '0');
        dv_a <= '1';
        dv_b <= '1';
        wait for clk_period;
        dv_a <= '0';
        dv_b <= '0';
        wait for 20 ns;

        report "Test 3:";
        report "o_dv = " & std_logic'image(o_dv);
        report "o_P (IM|RE) = " & integer'image(to_integer(signed(o_P(N*4+1 downto N*2+1)))) & " | " &
                                    integer'image(to_integer(signed(o_P(N*2 downto 0))));

        wait;
    end process;

end Behavioral;
