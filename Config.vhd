library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Config is
    Port (
        ADC_CLK_10       : in  STD_LOGIC;
        MAX10_CLK1_50   : in  STD_LOGIC;
        MAX10_CLK2_50   : in  STD_LOGIC;
        DRAM_ADDR       : out STD_LOGIC_VECTOR(12 downto 0);
        DRAM_BA         : out STD_LOGIC_VECTOR(1 downto 0);
        DRAM_CAS_N      : out STD_LOGIC;
        DRAM_CKE        : out STD_LOGIC;
        DRAM_CLK        : out STD_LOGIC;
        DRAM_CS_N       : out STD_LOGIC;
        DRAM_DQ         : inout STD_LOGIC_VECTOR(15 downto 0);
        DRAM_LDQM       : out STD_LOGIC;
        DRAM_RAS_N      : out STD_LOGIC;
        DRAM_UDQM       : out STD_LOGIC;
        DRAM_WE_N       : out STD_LOGIC;
        HEX0            : out STD_LOGIC_VECTOR(7 downto 0);
        HEX1            : out STD_LOGIC_VECTOR(7 downto 0);
        HEX2            : out STD_LOGIC_VECTOR(7 downto 0);
        HEX3            : out STD_LOGIC_VECTOR(7 downto 0);
        HEX4            : out STD_LOGIC_VECTOR(7 downto 0);
        HEX5            : out STD_LOGIC_VECTOR(7 downto 0);
        KEY             : in  STD_LOGIC_VECTOR(1 downto 0);
        LEDR            : out STD_LOGIC_VECTOR(9 downto 0);
        SW              : in  STD_LOGIC_VECTOR(9 downto 0);
        VGA_B           : out STD_LOGIC_VECTOR(3 downto 0);
        VGA_G           : out STD_LOGIC_VECTOR(3 downto 0);
        VGA_HS          : out STD_LOGIC;
        VGA_R           : out STD_LOGIC_VECTOR(3 downto 0);
        VGA_VS          : out STD_LOGIC;
        GSENSOR_CS_N    : out STD_LOGIC;
        GSENSOR_INT     : in  STD_LOGIC_VECTOR(2 downto 1);
        GSENSOR_SCLK    : out STD_LOGIC;
        GSENSOR_SDI     : inout STD_LOGIC;
        GSENSOR_SDO     : inout STD_LOGIC;
        ARDUINO_IO      : inout STD_LOGIC_VECTOR(15 downto 0);
        ARDUINO_RESET_N : inout STD_LOGIC
    );
end Config;

architecture behavioral of Config is 
begin
    Breakout : entity work.Breakout
    port map (
        -- Clock input
        clk                => ADC_CLK_10,
        --MAX10_CLK1_50    => MAX10_CLK1_50,
        --MAX10_CLK2_50    => MAX10_CLK2_50,
        --DRAM_ADDR        => DRAM_ADDR,
        --DRAM_BA          => DRAM_BA,
        --DRAM_CAS_N       => DRAM_CAS_N,
        --DRAM_CKE         => DRAM_CKE,
        --DRAM_CLK         => DRAM_CLK,
        --DRAM_CS_N        => DRAM_CS_N,
        --DRAM_DQ          => DRAM_DQ,
        --DRAM_LDQM        => DRAM_LDQM,
        --DRAM_RAS_N       => DRAM_RAS_N,
        --DRAM_UDQM        => DRAM_UDQM,
        --DRAM_WE_N        => DRAM_WE_N,
        -- HEX displays
        --hex0             => HEX0,
        --hex1             => HEX1,
        --hex2             => HEX2,
        --hex3             => HEX3,
        --hex4             => HEX4,
        --hex5             => HEX5,
        --KEY              => KEY,
        rst              => KEY(0),
        drop_btn         => KEY(1), 
        --led              => LEDR,
        --sw               => SW
        VGA_B            => VGA_B,
        VGA_G            => VGA_G,
        VGA_HS           => VGA_HS,
        VGA_R            => VGA_R,
        VGA_VS           => VGA_VS
        --GSENSOR_CS_N     => GSENSOR_CS_N,
        --GSENSOR_INT      => GSENSOR_INT,
        --GSENSOR_SCLK     => GSENSOR_SCLK,
        --GSENSOR_SDI      => GSENSOR_SDI,
        --GSENSOR_SDO      => GSENSOR_SDO,
        --ARDUINO_IO       => ARDUINO_IO,
        --ARDUINO_RESET_N  => ARDUINO_RESET_N
        
    );
end behavioral;