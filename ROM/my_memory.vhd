----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 19.11.2025 14:12:05
-- Design Name: 
-- Module Name: my_memory - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


--library IEEE;
--use IEEE.STD_LOGIC_1164.ALL;
--use IEEE.NUMERIC_STD.ALL;
--
--entity my_memory is
--generic(
--    addr_size   : integer := 5;
--    d_size      : integer := 16
--);
--port(
--    clk       : in  std_logic;
--    en        : in  std_logic;
--
--    addr_a    : in  std_logic_vector(addr_size-1 downto 0);
--    addr_b    : in  std_logic_vector(addr_size-1 downto 0);
--
--    o_data_a  : out signed(d_size-1 downto 0);
--    o_data_b  : out signed(d_size-1 downto 0)
--);
--end my_memory;
--
--architecture Behavioral of my_memory is
--
--    -- Memory type
--    type mem_t is array (0 to 2**addr_size - 1) of signed(d_size-1 downto 0);
--    signal mem : mem_t;
--
--    -------------------------------------------------------------------
--    -- Force Vivado to infer BLOCK RAM
--    -------------------------------------------------------------------
--  --  attribute ram_style : string;
--  --  attribute ram_style of mem : signal is "block";
--
--    -------------------------------------------------------------------
--    -- Initialization file
--    -------------------------------------------------------------------
--    attribute INIT_FILE : string;
--    attribute INIT_FILE of mem : signal is "rom_output.hex";
--
--begin
--
--process(clk)
--begin
--    if rising_edge(clk) then
--        if en = '1' then
--            o_data_a <= mem(to_integer(unsigned(addr_a)));
--            o_data_b <= mem(to_integer(unsigned(addr_b)));
--        end if;
--    end if;
--end process;
--
--end Behavioral;
--


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;

entity my_memory is
    generic(
        ADDR_SIZE : integer := 15;  -- 32k locations
        DATA_SIZE : integer := 16
    );
    port(
        clk  : in  std_logic;
        en   : in  std_logic;
        addr : in  std_logic_vector(ADDR_SIZE-1 downto 0);
        dout : out std_logic_vector(DATA_SIZE-1 downto 0)
    );
end my_memory;

architecture behav of my_memory is

    type ram_t is array (0 to 2**ADDR_SIZE - 1) of std_logic_vector(DATA_SIZE-1 downto 0);

    -- funzione helper: converte stringa esadecimale in std_logic_vector
    function hexstr_to_slv(s: string; bits: integer) return std_logic_vector is
        variable result: std_logic_vector(bits-1 downto 0) := (others => '0');
        variable v: integer := 0;
    begin
        for i in s'range loop
            if s(i) >= '0' and s(i) <= '9' then
                v := v * 16 + integer'VALUE(s(i) - '0');
            elsif s(i) >= 'A' and s(i) <= 'F' then
                v := v * 16 + 10 + integer'VALUE(s(i) - 'A');
            elsif s(i) >= 'a' and s(i) <= 'f' then
                v := v * 16 + 10 + integer'VALUE(s(i) - 'a');
            end if;
        end loop;
        result := std_logic_vector(to_unsigned(v, bits));
        return result;
    end function;

    impure function load_hex(filename: string) return ram_t is
        file f : text open read_mode is filename;
        variable l : line;
        variable mem : ram_t := (others => (others => '0'));
        variable i : integer := 0;
        variable s : string(1 to 100);
    begin
        while not endfile(f) loop
            readline(f, l);
            read(l, s);
            if i <= mem'high then
                mem(i) := hexstr_to_slv(s, DATA_SIZE);
                i := i + 1;
            end if;
        end loop;
        return mem;
    end function;

    signal ram : ram_t := load_hex("rom_output.hex");

    attribute ram_style : string;
    attribute ram_style of ram : signal is "block";

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if en = '1' then
                dout <= ram(to_integer(unsigned(addr)));
            end if;
        end if;
    end process;

end behav;
