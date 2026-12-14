library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity breakout is
    port(
        clk       : in STD_LOGIC;
        rst       : in STD_LOGIC;
		drop_btn  : in STD_LOGIC;
		buzzer    : out STD_LOGIC;

		VGA_R     : out STD_LOGIC_VECTOR (3 downto 0);
        VGA_G     : out STD_LOGIC_VECTOR (3 downto 0);
        VGA_B     : out STD_LOGIC_VECTOR (3 downto 0);
        VGA_HS    : out STD_LOGIC;        
        VGA_VS    : out STD_LOGIC
    );
end breakout;

architecture behavioral of breakout is

    component vga_pll
	port
	(
		areset		: in STD_LOGIC  := '0';
		inclk0		: in STD_LOGIC  := '0';
		c0		    : out STD_LOGIC ;
		locked		: out STD_LOGIC 
	);
    end component;

    signal color            : STD_LOGIC_VECTOR(11 downto 0) := x"282";
    signal count            : integer := 0;
    signal visible          : STD_LOGIC;
    signal vga_clk          : STD_LOGIC;
    signal x, y             : unsigned(9 downto 0);
    signal raw_paddle_pos   : std_logic_vector(11 downto 0);
    signal bricks : work.game_pkg.grid_t;

    begin

        vga_pll_inst : vga_pll
        port map (
            areset => '0',
            inclk0 => clk,
            c0     => vga_clk,
            locked => open
        );
        adc_inst : entity work.adc
        port map(
            clk    => clk,
            rst    => rst,
            data   => raw_paddle_pos
        );
        

        vga_inst : entity work.vga
        port map (
            vga_clk => vga_clk,
            rst     => rst,
            visible => visible,
            vga_hs  => VGA_HS,
            vga_vs  => VGA_VS,
            x       => x,
            y       => y
        );
        game_logic_inst : entity work.game_logic
        port map(

        );

        


    -- VGA Outputs
    VGA_R   <= color(11 downto 8);
    VGA_G   <= color(7 downto 4);
    VGA_B   <= color(3 downto 0);
    
end behavioral;

