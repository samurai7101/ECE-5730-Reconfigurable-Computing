library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity vga is
    generic(
        H_VIS      : natural := 640;
        H_FRONT    : natural := 16;
        H_SYNC     : natural := 96;
        H_BACK     : natural := 48;
        V_VIS      : natural := 480;
        V_FRONT    : natural := 10;
        V_SYNC     : natural := 2;
        V_BACK     : natural := 33
    );
    port (
        vga_clk : in  STD_LOGIC;
        rst     : in  STD_LOGIC;

        VGA_HS  : out STD_LOGIC;
        VGA_VS  : out STD_LOGIC;
        visible : out STD_LOGIC;

        x       : out UNSIGNED(9 downto 0);
        y       : out UNSIGNED(9 downto 0);

    );
end vga;

architecture behavioral of vga is
    
    constant H_TOTAL : natural := H_VIS + H_FRONT + H_SYNC + H_BACK; 
    constant V_TOTAL : natural := V_VIS + V_FRONT + V_SYNC + V_BACK;

    signal h_count : natural range 0 to H_TOTAL - 1;
    signal v_count : natural range 0 to V_TOTAL - 1;


begin
    
    process (vga_clk)
    begin
        if rising_edge(vga_clk) then
            if rst = '0' then
                h_count <= 0;
                v_count <= 0;
            elsif h_count = H_TOTAL - 1 then
                h_count <= 0;
                if v_count = V_TOTAL - 1 then
                    v_count <= 0;
                else
                    v_count <= v_count + 1;
                end if;
            else
                h_count <= h_count + 1;
            end if;
        end if;
    end process;

VGA_HS <= '0' when (h_count >= H_VIS + H_FRONT and h_count < H_VIS + H_FRONT + H_SYNC) else '1';
VGA_VS <= '0' when (v_count >= V_VIS + V_FRONT and v_count < V_VIS + V_FRONT + V_SYNC) else '1';

visible <= '1' when (h_count < 640 and v_count < 480) else '0';

x <= to_unsigned(h_count, 10);
y <= to_unsigned(v_count, 10);

end behavioral;