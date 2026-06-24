----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.10.2025 17:00:12
-- Design Name: 
-- Module Name: compteur - Behavioral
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


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.std_logic_arith.all;
use IEEE.std_logic_unsigned.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity compteur is
    Port ( h : in STD_LOGIC;
           reset : in STD_LOGIC;
           s : out STD_LOGIC_vector(3 downto 0));
end compteur;

architecture Behavioral of compteur is
signal stemp: std_logic_vector(3 downto 0); 
begin
process(h,reset) 
begin
if reset='1' then stemp<="0000";
elsif h'event and h='1' then 
stemp<=stemp+1 ; 
end if ; 
end process ; 
s<=stemp;
end behavioral;
