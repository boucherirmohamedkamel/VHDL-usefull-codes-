----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.10.2025 20:58:19
-- Design Name: 
-- Module Name: latch - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity latch is
    Port ( d : in STD_LOGIC;
           h,set,reset : in STD_LOGIC;
           q,qb : out STD_LOGIC);
end latch;

architecture Behavioral of latch is

signal qtemp : std_logic;

begin
wait on h,set,reset ;
if h='1' and set='1' then qtemp<='1'; 
elsif h='1' and reset='1' then qtemp<='0';
elsif h='1' then qtemp<=d; 
end if ; 
end process; 
q<=qtemp; 
qb<=not(qtemp);
end Behavioral;
