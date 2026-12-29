`timescale 1ns/1ps
// SPDX-License-Identifier: GPL-2.0-only
// Derived from MiSTer-devel/GBA_MiSTer 93790a023395bbd90e5eaf4dfb2cb5910afd55f5 and AX7020. See LICENSE and origin.csv.
module gba_savestates_Barch_0_65536_196608_c4ea21bb365bbeeaf5f2c654883e56d11e43c44e
  (input  clk100,
   input  gb_on,
   output reset,
   output load_done,
   input  increasessheadercount,
   input  save,
   input  load,
   input  [31:0] savestate_address,
   output savestate_busy,
   input  cpu_jump,
   input [101:0] rx_internal_bus_out, output [101:0] tx_internal_bus_out,
   output loading_savestate,
   output saving_savestate,
   output sleep_savestate,
   input  bus_ena_in,
   input [101:0] rx_gb_bus, output [101:0] tx_gb_bus,
   output [27:0] save_busaddr,
   output save_busrnw,
   output [1:0] save_busacc,
   output [31:0] save_buswritedata,
   output save_bus_ena,
   input  [31:0] save_busreaddata,
   input  save_busreaddone,
   output [63:0] bus_out_din,
   input  [63:0] bus_out_dout,
   output [25:0] bus_out_adr,
   output bus_out_rnw,
   output bus_out_ena,
   output bus_out_active,
   output [7:0] bus_out_be,
   input  bus_out_done);
  localparam [101:0] n1446 = 102'b0;
  wire [101:0] esc_n1447_o ;
  wire [31:0] n1448;
  wire [31:0] n1449;
  wire [27:0] n1450;
  wire n1451;
  wire n1452;
  wire n1453;
  wire [1:0] n1454;
  wire [3:0] n1455;
  wire n1456;
  wire [101:0] esc_n1464_o ;
  wire [31:0] n1465;
  wire [31:0] n1466;
  wire [27:0] n1467;
  wire n1468;
  wire n1469;
  wire n1470;
  wire [1:0] n1471;
  wire [3:0] n1472;
  wire n1473;
  wire [2:0] savetype_counter;
  wire [2:0] regdefault_counter;
  wire [4:0] state;
  wire [17:0] count;
  wire [17:0] maxcount;
  wire [6:0] settle;
  wire gb_on_1;
  wire [7:0] registerram_addr_r;
  wire [7:0] registerram_addr_w;
  wire [31:0] registerram_dataout;
  wire [31:0] registerram_datain;
  wire [3:0] registerram_we;
  wire registerram_readen;
  wire registerram_readvalid;
  wire [63:0] internal_databuffer;
  wire first_dword;
  wire [31:0] header_amount;
  localparam [1:0] n1504 = 2'b10;
  wire [7:0] gregisterram_n1_registerram_dout_single;
  wire [7:0] gregisterram_n1_registerram_din_single;
  wire [7:0] esc_gregisterram_n1_iregisterram_dataout_b ;
  localparam [7:0] n1507 = 8'b00000000;
  localparam n1509 = 1'b0;
  localparam n1510 = 1'b1;
  wire n1511;
  localparam n1512 = 1'b0;
  wire [7:0] n1513;
  wire [7:0] gregisterram_n2_registerram_dout_single;
  wire [7:0] gregisterram_n2_registerram_din_single;
  wire [7:0] esc_gregisterram_n2_iregisterram_dataout_b ;
  localparam [7:0] n1514 = 8'b00000000;
  localparam n1516 = 1'b0;
  localparam n1517 = 1'b1;
  wire n1518;
  localparam n1519 = 1'b0;
  wire [7:0] n1520;
  wire [7:0] gregisterram_n3_registerram_dout_single;
  wire [7:0] gregisterram_n3_registerram_din_single;
  wire [7:0] esc_gregisterram_n3_iregisterram_dataout_b ;
  localparam [7:0] n1521 = 8'b00000000;
  localparam n1523 = 1'b0;
  localparam n1524 = 1'b1;
  wire n1525;
  localparam n1526 = 1'b0;
  wire [7:0] n1527;
  wire [7:0] gregisterram_n4_registerram_dout_single;
  wire [7:0] gregisterram_n4_registerram_din_single;
  wire [7:0] esc_gregisterram_n4_iregisterram_dataout_b ;
  localparam [7:0] n1528 = 8'b00000000;
  localparam n1530 = 1'b0;
  localparam n1531 = 1'b1;
  wire n1532;
  localparam n1533 = 1'b0;
  wire [7:0] n1534;
  wire n1537;
  wire n1538;
  wire n1545;
  wire n1546;
  wire n1547;
  wire n1548;
  wire n1549;
  wire n1550;
  wire [31:0] n1551;
  wire [7:0] n1552;
  wire [3:0] n1554;
  wire [31:0] n1556;
  wire n1558;
  wire [4:0] n1560;
  wire [6:0] n1562;
  wire n1563;
  wire [4:0] n1565;
  wire [6:0] n1566;
  wire [31:0] n1567;
  wire n1568;
  wire [4:0] n1569;
  wire [6:0] n1570;
  wire [7:0] n1571;
  wire [31:0] n1572;
  wire [3:0] n1574;
  wire [31:0] n1575;
  wire n1576;
  wire [4:0] n1578;
  wire [6:0] n1579;
  wire [7:0] n1580;
  wire [31:0] n1581;
  wire [3:0] n1583;
  wire [31:0] n1584;
  wire n1586;
  wire n1589;
  wire [31:0] n1590;
  wire n1592;
  wire [2:0] n1594;
  localparam [239:0] n1596 = 240'b000000000000000000000000100000000000000000000000000000000000000100000000001000000000000100000000000000000000000000100100000000000000000000000001000000000011000000000001000000000000000000000000001101000000000000000000000000100000000010001000;
  wire [2:0] n1599;
  wire [7:0] n1603;
  wire [31:0] n1605;
  wire [31:0] n1607;
  wire [2:0] n1608;
  wire n1611;
  wire [2:0] n1612;
  wire [4:0] n1614;
  wire [7:0] n1615;
  wire [31:0] n1616;
  wire [3:0] n1619;
  wire n1621;
  wire n1623;
  wire [4:0] n1625;
  wire [6:0] n1627;
  wire n1629;
  wire [31:0] n1630;
  wire n1632;
  wire [31:0] n1633;
  wire [31:0] n1635;
  wire [6:0] n1636;
  wire [31:0] n1638;
  wire [30:0] n1639;
  wire [25:0] n1640;
  wire [29:0] n1644;
  wire [28:0] n1645;
  wire [29:0] n1646;
  wire [29:0] n1647;
  wire n1649;
  wire n1651;
  wire [25:0] n1652;
  wire n1654;
  wire [4:0] n1656;
  wire [17:0] n1658;
  wire [6:0] n1659;
  wire n1661;
  wire [28:0] n1662;
  wire [29:0] n1663;
  wire [29:0] n1664;
  wire n1665;
  wire n1666;
  wire [25:0] n1667;
  wire n1668;
  wire [4:0] n1669;
  wire [17:0] n1670;
  wire [6:0] n1672;
  wire n1673;
  wire n1675;
  wire n1676;
  wire [27:0] n1677;
  wire [27:0] n1679;
  wire [31:0] n1681;
  wire [31:0] n1682;
  wire [27:0] n1683;
  wire [27:0] n1684;
  wire n1685;
  wire [4:0] n1687;
  wire [31:0] n1688;
  wire [31:0] n1689;
  wire [31:0] n1690;
  wire [31:0] n1691;
  wire n1693;
  wire n1695;
  wire n1696;
  wire [4:0] n1697;
  wire [63:0] n1698;
  wire [63:0] n1699;
  wire n1700;
  wire n1702;
  wire n1703;
  wire [63:0] n1704;
  wire n1707;
  wire n1709;
  wire [4:0] n1711;
  wire n1713;
  wire [25:0] n1715;
  wire [31:0] n1716;
  wire n1718;
  wire [31:0] n1719;
  wire [31:0] n1721;
  wire [17:0] n1722;
  wire [27:0] n1723;
  wire [27:0] n1725;
  wire [27:0] n1727;
  wire [27:0] n1728;
  wire n1729;
  wire [4:0] n1732;
  wire [17:0] n1734;
  wire [7:0] n1736;
  wire n1739;
  wire n1741;
  wire n1742;
  wire [25:0] n1743;
  wire n1745;
  wire [4:0] n1746;
  wire [17:0] n1747;
  wire [7:0] n1748;
  wire n1750;
  wire n1752;
  wire n1754;
  wire [31:0] n1755;
  wire [31:0] n1757;
  wire [7:0] n1758;
  wire [31:0] n1759;
  wire [31:0] n1760;
  wire [31:0] n1761;
  wire [31:0] n1762;
  wire n1765;
  wire n1767;
  wire [4:0] n1769;
  wire [7:0] n1770;
  wire n1773;
  wire n1775;
  wire [63:0] n1776;
  wire [63:0] n1777;
  wire n1779;
  wire n1780;
  wire [4:0] n1781;
  wire n1782;
  wire n1784;
  wire n1785;
  wire n1787;
  wire [25:0] n1789;
  wire [31:0] n1790;
  wire n1792;
  wire [31:0] n1793;
  wire [31:0] n1795;
  wire [17:0] n1796;
  wire [31:0] n1797;
  wire [31:0] n1799;
  wire [7:0] n1800;
  wire [4:0] n1803;
  wire [17:0] n1804;
  wire [7:0] n1805;
  wire n1808;
  wire n1810;
  wire [25:0] n1811;
  wire n1813;
  wire [4:0] n1814;
  wire n1815;
  wire n1816;
  wire n1818;
  wire n1819;
  wire n1821;
  wire [31:0] n1822;
  wire n1824;
  wire [2:0] n1826;
  localparam [299:0] n1828 = 300'b000000000000000100000000000000000010000000000000000000000000000000000000000000100000000000000011000000000000000000000000000000000000000000000001000000000101000000000000000000000000000000000000000001100000000000000110000000000000000000000000000000000000000000000001000000000111000000000000000000000000;
  wire [17:0] n1830;
  wire [2:0] n1832;
  wire [30:0] n1835;
  wire [25:0] n1836;
  wire [63:0] n1838;
  wire n1839;
  wire [7:0] n1842;
  wire [27:0] n1843;
  wire n1846;
  wire [63:0] n1847;
  wire [25:0] n1848;
  wire n1851;
  wire n1853;
  wire [7:0] n1855;
  wire [4:0] n1858;
  wire [17:0] n1860;
  wire [17:0] n1861;
  wire n1863;
  wire n1865;
  wire [27:0] n1867;
  wire [27:0] n1868;
  wire n1871;
  wire [31:0] n1872;
  wire [31:0] n1873;
  wire [31:0] n1874;
  wire [31:0] n1875;
  wire n1878;
  wire n1880;
  wire [4:0] n1882;
  wire n1884;
  wire n1885;
  wire n1887;
  wire [63:0] n1888;
  wire [63:0] n1889;
  wire n1891;
  wire n1892;
  wire [4:0] n1893;
  wire n1894;
  wire n1896;
  wire [25:0] n1898;
  wire [31:0] n1899;
  wire [31:0] n1900;
  wire n1901;
  wire [31:0] n1902;
  wire [31:0] n1904;
  wire [17:0] n1905;
  wire [27:0] n1907;
  wire [31:0] n1908;
  wire [31:0] n1910;
  wire [2:0] n1911;
  wire [27:0] n1912;
  wire n1915;
  wire [2:0] n1916;
  wire [4:0] n1919;
  wire [17:0] n1920;
  wire n1922;
  wire n1923;
  wire n1925;
  wire [25:0] n1926;
  wire n1928;
  wire [2:0] n1929;
  wire [4:0] n1930;
  wire n1931;
  wire n1932;
  wire n1934;
  wire n1936;
  wire n1938;
  wire n1940;
  wire [4:0] n1942;
  wire n1944;
  wire [31:0] n1945;
  wire n1947;
  wire [31:0] n1948;
  wire [31:0] n1950;
  wire [6:0] n1951;
  wire [30:0] n1952;
  wire [25:0] n1953;
  wire [25:0] n1954;
  wire n1956;
  wire n1959;
  wire n1961;
  wire [4:0] n1963;
  wire [6:0] n1964;
  wire [25:0] n1965;
  wire n1966;
  wire n1968;
  wire n1969;
  wire [4:0] n1970;
  wire [6:0] n1972;
  wire n1974;
  wire [31:0] n1975;
  wire n1977;
  wire [31:0] n1978;
  wire [31:0] n1980;
  wire [30:0] n1981;
  wire [25:0] n1982;
  wire [28:0] n1985;
  wire [28:0] n1986;
  wire [28:0] n1987;
  wire n1989;
  wire n1991;
  wire n1993;
  wire [25:0] n1994;
  wire n1996;
  wire n1999;
  wire n2002;
  wire [4:0] n2006;
  wire [17:0] n2008;
  wire [31:0] n2009;
  wire n2011;
  wire n2012;
  wire n2013;
  wire n2014;
  wire n2015;
  wire n2016;
  wire n2018;
  wire n2019;
  wire [4:0] n2020;
  wire n2021;
  wire n2022;
  wire n2024;
  wire [31:0] n2025;
  wire [31:0] n2027;
  wire [31:0] n2028;
  wire n2029;
  wire n2031;
  wire [4:0] n2033;
  wire n2035;
  wire n2036;
  wire [27:0] n2037;
  wire [27:0] n2039;
  wire [31:0] n2040;
  wire [31:0] n2042;
  wire [31:0] n2043;
  wire [27:0] n2044;
  wire [27:0] n2045;
  wire n2046;
  wire [4:0] n2048;
  wire n2050;
  wire n2051;
  wire [25:0] n2053;
  wire [31:0] n2054;
  wire n2056;
  wire [31:0] n2057;
  wire [31:0] n2059;
  wire [17:0] n2060;
  wire [27:0] n2061;
  wire [27:0] n2063;
  wire [27:0] n2064;
  wire [27:0] n2065;
  wire [27:0] n2067;
  wire [4:0] n2070;
  wire [17:0] n2072;
  wire [7:0] n2074;
  wire n2076;
  wire [27:0] n2077;
  wire [25:0] n2078;
  wire n2081;
  wire n2083;
  wire [4:0] n2084;
  wire [17:0] n2085;
  wire [7:0] n2086;
  wire n2088;
  wire [31:0] n2089;
  wire [31:0] n2090;
  wire [31:0] n2091;
  wire n2094;
  wire n2096;
  wire [4:0] n2098;
  wire [31:0] n2099;
  wire [3:0] n2102;
  wire n2104;
  wire [27:0] n2106;
  wire [31:0] n2107;
  wire [31:0] n2108;
  wire [31:0] n2109;
  wire [31:0] n2111;
  wire [7:0] n2112;
  wire [27:0] n2113;
  wire [31:0] n2114;
  wire n2117;
  wire [4:0] n2119;
  wire [7:0] n2120;
  wire [31:0] n2121;
  wire [3:0] n2124;
  wire n2126;
  wire [27:0] n2128;
  wire [25:0] n2130;
  wire [31:0] n2131;
  wire n2133;
  wire [31:0] n2134;
  wire [31:0] n2136;
  wire [17:0] n2137;
  wire [31:0] n2138;
  wire [31:0] n2140;
  wire [7:0] n2141;
  wire n2144;
  wire n2146;
  wire [4:0] n2149;
  wire [17:0] n2150;
  wire [7:0] n2151;
  wire [27:0] n2152;
  wire [25:0] n2153;
  wire n2155;
  wire n2156;
  wire [4:0] n2157;
  wire n2158;
  wire n2159;
  wire n2161;
  wire [31:0] n2162;
  wire n2164;
  wire [2:0] n2166;
  wire [17:0] n2169;
  wire [2:0] n2171;
  wire n2176;
  wire n2179;
  wire n2181;
  wire n2183;
  wire [27:0] n2184;
  wire n2187;
  wire n2189;
  wire [4:0] n2192;
  wire [17:0] n2194;
  wire [17:0] n2195;
  wire n2197;
  wire [31:0] n2198;
  wire [31:0] n2199;
  wire n2202;
  wire n2204;
  wire [4:0] n2206;
  wire n2208;
  wire [27:0] n2210;
  wire [31:0] n2211;
  wire [27:0] n2212;
  wire [31:0] n2213;
  wire n2216;
  wire [4:0] n2218;
  wire n2220;
  wire [27:0] n2222;
  wire [25:0] n2224;
  wire [31:0] n2225;
  wire [31:0] n2226;
  wire n2227;
  wire [31:0] n2228;
  wire [31:0] n2230;
  wire [17:0] n2231;
  wire [31:0] n2232;
  wire [31:0] n2234;
  wire [2:0] n2235;
  wire n2238;
  wire n2240;
  wire [2:0] n2241;
  wire [4:0] n2244;
  wire [17:0] n2245;
  wire [27:0] n2246;
  wire [25:0] n2247;
  wire n2249;
  wire n2250;
  wire [2:0] n2251;
  wire [4:0] n2252;
  wire n2253;
  wire n2255;
  wire [25:0] n2256;
  reg n2259;
  reg n2263;
  wire [31:0] n2265;
  reg [31:0] n2267;
  wire [27:0] n2268;
  wire [27:0] n2269;
  wire [27:0] n2270;
  reg [27:0] n2272;
  wire n2273;
  wire n2274;
  wire n2275;
  reg n2277;
  wire n2278;
  reg n2280;
  reg n2282;
  reg n2284;
  reg n2286;
  reg n2288;
  reg [27:0] n2290;
  reg n2292;
  reg [31:0] n2294;
  reg n2297;
  reg [63:0] n2300;
  reg [25:0] n2302;
  reg n2304;
  reg n2307;
  reg n2310;
  reg [7:0] n2313;
  reg [2:0] n2317;
  reg [2:0] n2320;
  reg [4:0] n2323;
  reg [17:0] n2325;
  reg [17:0] n2327;
  reg [6:0] n2329;
  reg [7:0] n2331;
  reg [7:0] n2333;
  reg [31:0] n2335;
  reg [3:0] n2338;
  reg n2342;
  reg [63:0] n2345;
  reg n2347;
  reg [31:0] n2349;
  wire [29:0] n2352;
  wire [31:0] n2389;
  wire [101:0] n2392;
  reg n2393;
  reg n2394;
  wire n2395;
  reg n2396;
  wire [29:0] n2397;
  reg [29:0] n2398;
  wire [31:0] n2399;
  reg [31:0] n2400;
  reg n2401;
  reg n2402;
  reg n2403;
  reg [27:0] n2404;
  reg n2405;
  reg [31:0] n2406;
  reg n2407;
  reg [63:0] n2408;
  reg [25:0] n2409;
  reg n2410;
  reg n2411;
  reg n2412;
  reg [7:0] n2413;
  reg [2:0] n2414;
  reg [2:0] n2415;
  reg [4:0] n2416;
  reg [17:0] n2417;
  reg [17:0] n2418;
  reg [6:0] n2419;
  reg n2420;
  reg [7:0] n2421;
  reg [7:0] n2422;
  reg [31:0] n2423;
  reg [3:0] n2424;
  reg n2425;
  reg n2426;
  reg [63:0] n2427;
  reg n2428;
  reg [31:0] n2429;
  wire [231:0] n2430;
  wire [319:0] n2432;
  wire [39:0] n2433;
  wire [31:0] n2434;
  wire [237:0] n2435;
  wire [319:0] n2437;
  wire [39:0] n2438;
  wire [5:0] n2439;
  wire [271:0] n2440;
  wire [479:0] n2442;
  wire [59:0] n2443;
  wire [31:0] n2444;
  wire [479:0] n2446;
  wire [59:0] n2447;
  wire [27:0] n2448;
  wire [271:0] n2449;
  wire [479:0] n2451;
  wire [59:0] n2452;
  wire [31:0] n2453;
  wire [479:0] n2455;
  wire [59:0] n2456;
  wire [27:0] n2457;
  assign reset = n2393; //(module output)
  assign load_done = n2394; //(module output)
  assign savestate_busy = n1538; //(module output)
  assign loading_savestate = n2401; //(module output)
  assign saving_savestate = n2402; //(module output)
  assign sleep_savestate = n2403; //(module output)
  assign save_busaddr = n2404; //(module output)
  assign save_busrnw = n2405; //(module output)
  assign save_busacc = n1504; //(module output)
  assign save_buswritedata = n2406; //(module output)
  assign save_bus_ena = n2407; //(module output)
  assign bus_out_din = n2408; //(module output)
  assign bus_out_adr = n2409; //(module output)
  assign bus_out_rnw = n2410; //(module output)
  assign bus_out_ena = n2411; //(module output)
  assign bus_out_active = n2412; //(module output)
  assign bus_out_be = n2413; //(module output)
  assign tx_internal_bus_out = n2392; // (inout - port)
  assign esc_n1447_o  = rx_internal_bus_out; // (inout - read)
  assign tx_gb_bus = 102'b0; // (inout - port)
  assign esc_n1464_o  = rx_gb_bus; // (inout - read)
  assign savetype_counter = n2414; // (signal)
  assign regdefault_counter = n2415; // (signal)
  assign state = n2416;
  assign count = n2417;
  assign maxcount = n2418; // (signal)
  assign settle = n2419;
  assign gb_on_1 = n2420;
  assign registerram_addr_r = n2421;
  assign registerram_addr_w = n2422;
  assign registerram_dataout = n2389;
  assign registerram_datain = n2423;
  assign registerram_we = n2424;
  assign registerram_readen = n2425; // (signal)
  assign registerram_readvalid = n2426; // (signal)
  assign internal_databuffer = n2427;
  assign first_dword = n2428;
  assign header_amount = n2429;
  assign gregisterram_n1_registerram_din_single = n1513; // (signal)
  syncramdual_Brtl_Lmem_8_8 gregisterram_n1_iregisterram (
    .clk(clk100),
    .addr_a(registerram_addr_r),
    .datain_a(8'b00000000),
    .we_a(1'b0),
    .re_a(1'b1),
    .addr_b(registerram_addr_w),
    .datain_b(gregisterram_n1_registerram_din_single),
    .we_b(n1511),
    .re_b(1'b0),
    .dataout_a(gregisterram_n1_registerram_dout_single),
    .dataout_b());
  assign n1511 = registerram_we[0]; // extract
  assign n1513 = registerram_datain[7:0]; // extract
  assign gregisterram_n2_registerram_din_single = n1520; // (signal)
  syncramdual_Brtl_Lmem_8_8 gregisterram_n2_iregisterram (
    .clk(clk100),
    .addr_a(registerram_addr_r),
    .datain_a(8'b00000000),
    .we_a(1'b0),
    .re_a(1'b1),
    .addr_b(registerram_addr_w),
    .datain_b(gregisterram_n2_registerram_din_single),
    .we_b(n1518),
    .re_b(1'b0),
    .dataout_a(gregisterram_n2_registerram_dout_single),
    .dataout_b());
  assign n1518 = registerram_we[1]; // extract
  assign n1520 = registerram_datain[15:8]; // extract
  assign gregisterram_n3_registerram_din_single = n1527; // (signal)
  syncramdual_Brtl_Lmem_8_8 gregisterram_n3_iregisterram (
    .clk(clk100),
    .addr_a(registerram_addr_r),
    .datain_a(8'b00000000),
    .we_a(1'b0),
    .re_a(1'b1),
    .addr_b(registerram_addr_w),
    .datain_b(gregisterram_n3_registerram_din_single),
    .we_b(n1525),
    .re_b(1'b0),
    .dataout_a(gregisterram_n3_registerram_dout_single),
    .dataout_b());
  assign n1525 = registerram_we[2]; // extract
  assign n1527 = registerram_datain[23:16]; // extract
  assign gregisterram_n4_registerram_din_single = n1534; // (signal)
  syncramdual_Brtl_Lmem_8_8 gregisterram_n4_iregisterram (
    .clk(clk100),
    .addr_a(registerram_addr_r),
    .datain_a(8'b00000000),
    .we_a(1'b0),
    .re_a(1'b1),
    .addr_b(registerram_addr_w),
    .datain_b(gregisterram_n4_registerram_din_single),
    .we_b(n1532),
    .re_b(1'b0),
    .dataout_a(gregisterram_n4_registerram_dout_single),
    .dataout_b());
  assign n1532 = registerram_we[3]; // extract
  assign n1534 = registerram_datain[31:24]; // extract
  assign n1537 = state == 5'b00000;
  assign n1538 = n1537 ? 1'b0 : 1'b1;
  assign n1545 = ~gb_on;
  assign n1546 = gb_on_1 & n1545;
  assign n1547 = esc_n1464_o [93]; // extract
  assign n1548 = esc_n1464_o [92]; // extract
  assign n1549 = ~n1548;
  assign n1550 = n1549 & n1547;
  assign n1551 = esc_n1464_o [31:0]; // extract
  assign n1552 = esc_n1464_o [73:66]; // extract
  assign n1554 = esc_n1464_o [100:97]; // extract
  assign n1556 = header_amount + 32'b00000000000000000000000000000001;
  assign n1558 = load ? 1'b1 : n2403;
  assign n1560 = load ? 5'b01110 : state;
  assign n1562 = load ? 7'b0000000 : settle;
  assign n1563 = save ? n2403 : n1558;
  assign n1565 = save ? 5'b00011 : n1560;
  assign n1566 = save ? settle : n1562;
  assign n1567 = save ? n1556 : header_amount;
  assign n1568 = n1550 ? n2403 : n1563;
  assign n1569 = n1550 ? state : n1565;
  assign n1570 = n1550 ? settle : n1566;
  assign n1571 = n1550 ? n1552 : registerram_addr_w;
  assign n1572 = n1550 ? n1551 : registerram_datain;
  assign n1574 = n1550 ? n1554 : 4'b0000;
  assign n1575 = n1550 ? header_amount : n1567;
  assign n1576 = n1546 ? n2403 : n1568;
  assign n1578 = n1546 ? 5'b00001 : n1569;
  assign n1579 = n1546 ? settle : n1570;
  assign n1580 = n1546 ? registerram_addr_w : n1571;
  assign n1581 = n1546 ? registerram_datain : n1572;
  assign n1583 = n1546 ? 4'b0000 : n1574;
  assign n1584 = n1546 ? header_amount : n1575;
  assign n1586 = state == 5'b00000;
  assign n1589 = state == 5'b00001;
  assign n1590 = {29'b0, regdefault_counter};  // uext
  assign n1592 = $signed(n1590) < $signed(32'b00000000000000000000000000000110);
  assign n1594 = 3'b101 - regdefault_counter;
  assign n1599 = 3'b101 - regdefault_counter;
  assign n1603 = {2'b00, n2439};
  assign n1605 = {29'b0, regdefault_counter};  // uext
  assign n1607 = n1605 + 32'b00000000000000000000000000000001;
  assign n1608 = n1607[2:0];  // trunc
  assign n1611 = n1592 ? 1'b0 : 1'b1;
  assign n1612 = n1592 ? n1608 : regdefault_counter;
  assign n1614 = n1592 ? state : 5'b00000;
  assign n1615 = n1592 ? n1603 : registerram_addr_w;
  assign n1616 = n1592 ? n2434 : registerram_datain;
  assign n1619 = n1592 ? 4'b1111 : 4'b0000;
  assign n1621 = state == 5'b00010;
  assign n1623 = cpu_jump ? 1'b1 : n2403;
  assign n1625 = cpu_jump ? 5'b00100 : state;
  assign n1627 = cpu_jump ? 7'b0000000 : settle;
  assign n1629 = state == 5'b00011;
  assign n1630 = {25'b0, settle};  // uext
  assign n1632 = $signed(n1630) < $signed(32'b00000000000000000000000001100100);
  assign n1633 = {25'b0, settle};  // uext
  assign n1635 = n1633 + 32'b00000000000000000000000000000001;
  assign n1636 = n1635[6:0];  // trunc
  assign n1638 = savestate_address + 32'b00000000000000000000000000000010;
  assign n1639 = n1638[30:0];  // trunc
  assign n1640 = n1639[25:0];  // trunc
  assign n1644 = {1'b1, 1'b1, 28'b0000000000000000000000000000};
  assign n1645 = esc_n1447_o [92:64]; // extract
  assign n1646 = {1'b0, n1645};
  assign n1647 = n1632 ? n1646 : n1644;
  assign n1649 = n1632 ? n2402 : 1'b1;
  assign n1651 = n1632 ? n2405 : 1'b1;
  assign n1652 = n1632 ? n2409 : n1640;
  assign n1654 = n1632 ? n2410 : 1'b0;
  assign n1656 = n1632 ? state : 5'b00101;
  assign n1658 = n1632 ? count : 18'b000000000000000010;
  assign n1659 = n1632 ? n1636 : settle;
  assign n1661 = n1632 ? first_dword : 1'b1;
  assign n1662 = esc_n1447_o [92:64]; // extract
  assign n1663 = {1'b0, n1662};
  assign n1664 = bus_ena_in ? n1663 : n1647;
  assign n1665 = bus_ena_in ? n2402 : n1649;
  assign n1666 = bus_ena_in ? n2405 : n1651;
  assign n1667 = bus_ena_in ? n2409 : n1652;
  assign n1668 = bus_ena_in ? n2410 : n1654;
  assign n1669 = bus_ena_in ? state : n1656;
  assign n1670 = bus_ena_in ? count : n1658;
  assign n1672 = bus_ena_in ? 7'b0000000 : n1659;
  assign n1673 = bus_ena_in ? first_dword : n1661;
  assign n1675 = state == 5'b00100;
  assign n1676 = esc_n1447_o [94]; // extract
  assign n1677 = esc_n1447_o [91:64]; // extract
  assign n1679 = n1677 + 28'b0000000000000000000000000001;
  assign n1681 = esc_n1447_o [63:32]; // extract
  assign n1682 = esc_n1447_o [63:32]; // extract
  assign n1683 = esc_n1447_o [91:64]; // extract
  assign n1684 = n1695 ? n1679 : n1683;
  assign n1685 = n1696 ? 1'b1 : 1'b0;
  assign n1687 = first_dword ? state : 5'b00110;
  assign n1688 = internal_databuffer[31:0]; // extract
  assign n1689 = first_dword ? n1681 : n1688;
  assign n1690 = internal_databuffer[63:32]; // extract
  assign n1691 = first_dword ? n1690 : n1682;
  assign n1693 = n1700 ? 1'b0 : first_dword;
  assign n1695 = first_dword & n1676;
  assign n1696 = first_dword & n1676;
  assign n1697 = n1676 ? n1687 : state;
  assign n1698 = {n1691, n1689};
  assign n1699 = n1676 ? n1698 : internal_databuffer;
  assign n1700 = first_dword & n1676;
  assign n1702 = state == 5'b00101;
  assign n1703 = esc_n1447_o [94]; // extract
  assign n1704 = n1703 ? internal_databuffer : n2408;
  assign n1707 = n1703 ? 1'b1 : 1'b0;
  assign n1709 = n1703 ? 1'b1 : n2412;
  assign n1711 = n1703 ? 5'b00111 : state;
  assign n1713 = state == 5'b00110;
  assign n1715 = n2409 + 26'b00000000000000000000000010;
  assign n1716 = {14'b0, count};  // uext
  assign n1718 = $signed(n1716) < $signed(32'b00000000000000000000000001000100);
  assign n1719 = {14'b0, count};  // uext
  assign n1721 = n1719 + 32'b00000000000000000000000000000010;
  assign n1722 = n1721[17:0];  // trunc
  assign n1723 = esc_n1447_o [91:64]; // extract
  assign n1725 = n1723 + 28'b0000000000000000000000000001;
  assign n1727 = esc_n1447_o [91:64]; // extract
  assign n1728 = n1741 ? n1725 : n1727;
  assign n1729 = n1742 ? 1'b1 : 1'b0;
  assign n1732 = n1718 ? 5'b00101 : 5'b01000;
  assign n1734 = n1718 ? n1722 : 18'b000000000000000010;
  assign n1736 = n1718 ? registerram_addr_r : 8'b00000000;
  assign n1739 = n1718 ? 1'b0 : 1'b1;
  assign n1741 = n1718 & bus_out_done;
  assign n1742 = n1718 & bus_out_done;
  assign n1743 = bus_out_done ? n1715 : n2409;
  assign n1745 = bus_out_done ? 1'b0 : n2412;
  assign n1746 = bus_out_done ? n1732 : state;
  assign n1747 = bus_out_done ? n1734 : count;
  assign n1748 = bus_out_done ? n1736 : registerram_addr_r;
  assign n1750 = bus_out_done ? n1739 : 1'b0;
  assign n1752 = bus_out_done ? 1'b1 : first_dword;
  assign n1754 = state == 5'b00111;
  assign n1755 = {24'b0, registerram_addr_r};  // uext
  assign n1757 = n1755 + 32'b00000000000000000000000000000001;
  assign n1758 = n1757[7:0];  // trunc
  assign n1759 = n2408[31:0]; // extract
  assign n1760 = first_dword ? registerram_dataout : n1759;
  assign n1761 = n2408[63:32]; // extract
  assign n1762 = first_dword ? n1761 : registerram_dataout;
  assign n1765 = first_dword ? 1'b0 : 1'b1;
  assign n1767 = first_dword ? n2412 : 1'b1;
  assign n1769 = first_dword ? state : 5'b01001;
  assign n1770 = n1782 ? n1758 : registerram_addr_r;
  assign n1773 = first_dword ? 1'b1 : 1'b0;
  assign n1775 = n1785 ? 1'b0 : first_dword;
  assign n1776 = {n1762, n1760};
  assign n1777 = registerram_readvalid ? n1776 : n2408;
  assign n1779 = registerram_readvalid ? n1765 : 1'b0;
  assign n1780 = registerram_readvalid ? n1767 : n2412;
  assign n1781 = registerram_readvalid ? n1769 : state;
  assign n1782 = first_dword & registerram_readvalid;
  assign n1784 = registerram_readvalid ? n1773 : 1'b0;
  assign n1785 = first_dword & registerram_readvalid;
  assign n1787 = state == 5'b01000;
  assign n1789 = n2409 + 26'b00000000000000000000000010;
  assign n1790 = {14'b0, count};  // uext
  assign n1792 = $signed(n1790) < $signed(32'b00000000000000000000000100000000);
  assign n1793 = {14'b0, count};  // uext
  assign n1795 = n1793 + 32'b00000000000000000000000000000010;
  assign n1796 = n1795[17:0];  // trunc
  assign n1797 = {24'b0, registerram_addr_r};  // uext
  assign n1799 = n1797 + 32'b00000000000000000000000000000001;
  assign n1800 = n1799[7:0];  // trunc
  assign n1803 = n1792 ? 5'b01000 : 5'b01010;
  assign n1804 = n1815 ? n1796 : count;
  assign n1805 = n1816 ? n1800 : registerram_addr_r;
  assign n1808 = n1792 ? 1'b1 : 1'b0;
  assign n1810 = n1819 ? 1'b1 : first_dword;
  assign n1811 = bus_out_done ? n1789 : n2409;
  assign n1813 = bus_out_done ? 1'b0 : n2412;
  assign n1814 = bus_out_done ? n1803 : state;
  assign n1815 = n1792 & bus_out_done;
  assign n1816 = n1792 & bus_out_done;
  assign n1818 = bus_out_done ? n1808 : 1'b0;
  assign n1819 = n1792 & bus_out_done;
  assign n1821 = state == 5'b01001;
  assign n1822 = {29'b0, savetype_counter};  // uext
  assign n1824 = $signed(n1822) < $signed(32'b00000000000000000000000000000101);
  assign n1826 = 3'b100 - savetype_counter;
  assign n1830 = n2444[17:0];  // trunc
  assign n1832 = 3'b100 - savetype_counter;
  assign n1835 = savestate_address[30:0];  // trunc
  assign n1836 = n1835[25:0];  // trunc
  assign n1838 = {32'b00000000000000011000001101000110, header_amount};
  assign n1839 = ~increasessheadercount;
  assign n1842 = n1839 ? 8'b11110000 : 8'b11111111;
  assign n1843 = n1824 ? n2448 : n2404;
  assign n1846 = n1824 ? 1'b1 : 1'b0;
  assign n1847 = n1824 ? n2408 : n1838;
  assign n1848 = n1824 ? n2409 : n1836;
  assign n1851 = n1824 ? 1'b0 : 1'b1;
  assign n1853 = n1824 ? n2412 : 1'b1;
  assign n1855 = n1824 ? 8'b11111111 : n1842;
  assign n1858 = n1824 ? 5'b01011 : 5'b01101;
  assign n1860 = n1824 ? 18'b000000000000000010 : count;
  assign n1861 = n1824 ? n1830 : maxcount;
  assign n1863 = n1824 ? 1'b1 : first_dword;
  assign n1865 = state == 5'b01010;
  assign n1867 = n2404 + 28'b0000000000000000000000000100;
  assign n1868 = n1885 ? n1867 : n2404;
  assign n1871 = first_dword ? 1'b1 : 1'b0;
  assign n1872 = n2408[31:0]; // extract
  assign n1873 = first_dword ? save_busreaddata : n1872;
  assign n1874 = n2408[63:32]; // extract
  assign n1875 = first_dword ? n1874 : save_busreaddata;
  assign n1878 = first_dword ? 1'b0 : 1'b1;
  assign n1880 = first_dword ? n2412 : 1'b1;
  assign n1882 = first_dword ? state : 5'b01100;
  assign n1884 = n1894 ? 1'b0 : first_dword;
  assign n1885 = first_dword & save_busreaddone;
  assign n1887 = save_busreaddone ? n1871 : 1'b0;
  assign n1888 = {n1875, n1873};
  assign n1889 = save_busreaddone ? n1888 : n2408;
  assign n1891 = save_busreaddone ? n1878 : 1'b0;
  assign n1892 = save_busreaddone ? n1880 : n2412;
  assign n1893 = save_busreaddone ? n1882 : state;
  assign n1894 = first_dword & save_busreaddone;
  assign n1896 = state == 5'b01011;
  assign n1898 = n2409 + 26'b00000000000000000000000010;
  assign n1899 = {14'b0, count};  // uext
  assign n1900 = {14'b0, maxcount};  // uext
  assign n1901 = $signed(n1899) < $signed(n1900);
  assign n1902 = {14'b0, count};  // uext
  assign n1904 = n1902 + 32'b00000000000000000000000000000010;
  assign n1905 = n1904[17:0];  // trunc
  assign n1907 = n2404 + 28'b0000000000000000000000000100;
  assign n1908 = {29'b0, savetype_counter};  // uext
  assign n1910 = n1908 + 32'b00000000000000000000000000000001;
  assign n1911 = n1910[2:0];  // trunc
  assign n1912 = n1923 ? n1907 : n2404;
  assign n1915 = n1901 ? 1'b1 : 1'b0;
  assign n1916 = n1901 ? savetype_counter : n1911;
  assign n1919 = n1901 ? 5'b01011 : 5'b01010;
  assign n1920 = n1931 ? n1905 : count;
  assign n1922 = n1932 ? 1'b1 : first_dword;
  assign n1923 = n1901 & bus_out_done;
  assign n1925 = bus_out_done ? n1915 : 1'b0;
  assign n1926 = bus_out_done ? n1898 : n2409;
  assign n1928 = bus_out_done ? 1'b0 : n2412;
  assign n1929 = bus_out_done ? n1916 : savetype_counter;
  assign n1930 = bus_out_done ? n1919 : state;
  assign n1931 = n1901 & bus_out_done;
  assign n1932 = n1901 & bus_out_done;
  assign n1934 = state == 5'b01100;
  assign n1936 = bus_out_done ? 1'b0 : n2402;
  assign n1938 = bus_out_done ? 1'b0 : n2403;
  assign n1940 = bus_out_done ? 1'b0 : n2412;
  assign n1942 = bus_out_done ? 5'b00000 : state;
  assign n1944 = state == 5'b01101;
  assign n1945 = {25'b0, settle};  // uext
  assign n1947 = $signed(n1945) < $signed(32'b00000000000000000000000001100100);
  assign n1948 = {25'b0, settle};  // uext
  assign n1950 = n1948 + 32'b00000000000000000000000000000001;
  assign n1951 = n1950[6:0];  // trunc
  assign n1952 = savestate_address[30:0];  // trunc
  assign n1953 = n1952[25:0];  // trunc
  assign n1954 = n1947 ? n2409 : n1953;
  assign n1956 = n1947 ? n2410 : 1'b1;
  assign n1959 = n1947 ? 1'b0 : 1'b1;
  assign n1961 = n1947 ? n2412 : 1'b1;
  assign n1963 = n1947 ? state : 5'b01111;
  assign n1964 = n1947 ? n1951 : settle;
  assign n1965 = bus_ena_in ? n2409 : n1954;
  assign n1966 = bus_ena_in ? n2410 : n1956;
  assign n1968 = bus_ena_in ? 1'b0 : n1959;
  assign n1969 = bus_ena_in ? n2412 : n1961;
  assign n1970 = bus_ena_in ? state : n1963;
  assign n1972 = bus_ena_in ? 7'b0000000 : n1964;
  assign n1974 = state == 5'b01110;
  assign n1975 = bus_out_dout[63:32]; // extract
  assign n1977 = n1975 == 32'b00000000000000011000001101000110;
  assign n1978 = bus_out_dout[31:0]; // extract
  assign n1980 = savestate_address + 32'b00000000000000000000000000000010;
  assign n1981 = n1980[30:0];  // trunc
  assign n1982 = n1981[25:0];  // trunc
  assign n1985 = {1'b0, 28'b0000000000000000000000000000};
  assign n1986 = esc_n1447_o [92:64]; // extract
  assign n1987 = n2011 ? n1985 : n1986;
  assign n1989 = n2012 ? 1'b1 : n2401;
  assign n1991 = n1977 ? n2403 : 1'b0;
  assign n1993 = n2014 ? 1'b0 : n2405;
  assign n1994 = n2015 ? n1982 : n2409;
  assign n1996 = n2016 ? 1'b1 : n2410;
  assign n1999 = n1977 ? 1'b1 : 1'b0;
  assign n2002 = n1977 ? 1'b1 : 1'b0;
  assign n2006 = n1977 ? 5'b10000 : 5'b00000;
  assign n2008 = n2021 ? 18'b000000000000000010 : count;
  assign n2009 = n2022 ? n1978 : header_amount;
  assign n2011 = n1977 & bus_out_done;
  assign n2012 = n1977 & bus_out_done;
  assign n2013 = bus_out_done ? n1991 : n2403;
  assign n2014 = n1977 & bus_out_done;
  assign n2015 = n1977 & bus_out_done;
  assign n2016 = n1977 & bus_out_done;
  assign n2018 = bus_out_done ? n1999 : 1'b0;
  assign n2019 = bus_out_done ? n2002 : n2412;
  assign n2020 = bus_out_done ? n2006 : state;
  assign n2021 = n1977 & bus_out_done;
  assign n2022 = n1977 & bus_out_done;
  assign n2024 = state == 5'b01111;
  assign n2025 = bus_out_dout[31:0]; // extract
  assign n2027 = esc_n1447_o [31:0]; // extract
  assign n2028 = bus_out_done ? n2025 : n2027;
  assign n2029 = bus_out_done ? 1'b1 : 1'b0;
  assign n2031 = bus_out_done ? 1'b0 : n2412;
  assign n2033 = bus_out_done ? 5'b10001 : state;
  assign n2035 = state == 5'b10000;
  assign n2036 = esc_n1447_o [94]; // extract
  assign n2037 = esc_n1447_o [91:64]; // extract
  assign n2039 = n2037 + 28'b0000000000000000000000000001;
  assign n2040 = bus_out_dout[63:32]; // extract
  assign n2042 = esc_n1447_o [31:0]; // extract
  assign n2043 = n2036 ? n2040 : n2042;
  assign n2044 = esc_n1447_o [91:64]; // extract
  assign n2045 = n2036 ? n2039 : n2044;
  assign n2046 = n2036 ? 1'b1 : 1'b0;
  assign n2048 = n2036 ? 5'b10010 : state;
  assign n2050 = state == 5'b10001;
  assign n2051 = esc_n1447_o [94]; // extract
  assign n2053 = n2409 + 26'b00000000000000000000000010;
  assign n2054 = {14'b0, count};  // uext
  assign n2056 = $signed(n2054) < $signed(32'b00000000000000000000000001000100);
  assign n2057 = {14'b0, count};  // uext
  assign n2059 = n2057 + 32'b00000000000000000000000000000010;
  assign n2060 = n2059[17:0];  // trunc
  assign n2061 = esc_n1447_o [91:64]; // extract
  assign n2063 = n2061 + 28'b0000000000000000000000000001;
  assign n2064 = esc_n1447_o [91:64]; // extract
  assign n2065 = n2076 ? n2063 : n2064;
  assign n2067 = n2056 ? n2404 : 28'b0100000000000000000000000000;
  assign n2070 = n2056 ? 5'b10000 : 5'b10011;
  assign n2072 = n2056 ? n2060 : 18'b000000000000000010;
  assign n2074 = n2056 ? registerram_addr_w : 8'b00000000;
  assign n2076 = n2056 & n2051;
  assign n2077 = n2051 ? n2067 : n2404;
  assign n2078 = n2051 ? n2053 : n2409;
  assign n2081 = n2051 ? 1'b1 : 1'b0;
  assign n2083 = n2051 ? 1'b1 : n2412;
  assign n2084 = n2051 ? n2070 : state;
  assign n2085 = n2051 ? n2072 : count;
  assign n2086 = n2051 ? n2074 : registerram_addr_w;
  assign n2088 = state == 5'b10010;
  assign n2089 = bus_out_dout[31:0]; // extract
  assign n2090 = bus_out_dout[31:0]; // extract
  assign n2091 = bus_out_done ? n2089 : n2406;
  assign n2094 = bus_out_done ? 1'b1 : 1'b0;
  assign n2096 = bus_out_done ? 1'b0 : n2412;
  assign n2098 = bus_out_done ? 5'b10100 : state;
  assign n2099 = bus_out_done ? n2090 : registerram_datain;
  assign n2102 = bus_out_done ? 4'b1111 : 4'b0000;
  assign n2104 = state == 5'b10011;
  assign n2106 = n2404 + 28'b0000000000000000000000000100;
  assign n2107 = bus_out_dout[63:32]; // extract
  assign n2108 = bus_out_dout[63:32]; // extract
  assign n2109 = {24'b0, registerram_addr_w};  // uext
  assign n2111 = n2109 + 32'b00000000000000000000000000000001;
  assign n2112 = n2111[7:0];  // trunc
  assign n2113 = save_busreaddone ? n2106 : n2404;
  assign n2114 = save_busreaddone ? n2107 : n2406;
  assign n2117 = save_busreaddone ? 1'b1 : 1'b0;
  assign n2119 = save_busreaddone ? 5'b10101 : state;
  assign n2120 = save_busreaddone ? n2112 : registerram_addr_w;
  assign n2121 = save_busreaddone ? n2108 : registerram_datain;
  assign n2124 = save_busreaddone ? 4'b1111 : 4'b0000;
  assign n2126 = state == 5'b10100;
  assign n2128 = n2404 + 28'b0000000000000000000000000100;
  assign n2130 = n2409 + 26'b00000000000000000000000010;
  assign n2131 = {14'b0, count};  // uext
  assign n2133 = $signed(n2131) < $signed(32'b00000000000000000000000100000000);
  assign n2134 = {14'b0, count};  // uext
  assign n2136 = n2134 + 32'b00000000000000000000000000000010;
  assign n2137 = n2136[17:0];  // trunc
  assign n2138 = {24'b0, registerram_addr_w};  // uext
  assign n2140 = n2138 + 32'b00000000000000000000000000000001;
  assign n2141 = n2140[7:0];  // trunc
  assign n2144 = n2133 ? 1'b1 : 1'b0;
  assign n2146 = n2156 ? 1'b1 : n2412;
  assign n2149 = n2133 ? 5'b10011 : 5'b10110;
  assign n2150 = n2158 ? n2137 : count;
  assign n2151 = n2159 ? n2141 : registerram_addr_w;
  assign n2152 = save_busreaddone ? n2128 : n2404;
  assign n2153 = save_busreaddone ? n2130 : n2409;
  assign n2155 = save_busreaddone ? n2144 : 1'b0;
  assign n2156 = n2133 & save_busreaddone;
  assign n2157 = save_busreaddone ? n2149 : state;
  assign n2158 = n2133 & save_busreaddone;
  assign n2159 = n2133 & save_busreaddone;
  assign n2161 = state == 5'b10101;
  assign n2162 = {29'b0, savetype_counter};  // uext
  assign n2164 = $signed(n2162) < $signed(32'b00000000000000000000000000000101);
  assign n2166 = 3'b100 - savetype_counter;
  assign n2169 = n2453[17:0];  // trunc
  assign n2171 = 3'b100 - savetype_counter;
  assign n2176 = n2164 ? 1'b0 : 1'b1;
  assign n2179 = n2164 ? 1'b0 : 1'b1;
  assign n2181 = n2164 ? n2401 : 1'b0;
  assign n2183 = n2164 ? n2403 : 1'b0;
  assign n2184 = n2164 ? n2457 : n2404;
  assign n2187 = n2164 ? 1'b1 : 1'b0;
  assign n2189 = n2164 ? 1'b1 : n2412;
  assign n2192 = n2164 ? 5'b10111 : 5'b00000;
  assign n2194 = n2164 ? 18'b000000000000000010 : count;
  assign n2195 = n2164 ? n2169 : maxcount;
  assign n2197 = state == 5'b10110;
  assign n2198 = bus_out_dout[31:0]; // extract
  assign n2199 = bus_out_done ? n2198 : n2406;
  assign n2202 = bus_out_done ? 1'b1 : 1'b0;
  assign n2204 = bus_out_done ? 1'b0 : n2412;
  assign n2206 = bus_out_done ? 5'b11000 : state;
  assign n2208 = state == 5'b10111;
  assign n2210 = n2404 + 28'b0000000000000000000000000100;
  assign n2211 = bus_out_dout[63:32]; // extract
  assign n2212 = save_busreaddone ? n2210 : n2404;
  assign n2213 = save_busreaddone ? n2211 : n2406;
  assign n2216 = save_busreaddone ? 1'b1 : 1'b0;
  assign n2218 = save_busreaddone ? 5'b11001 : state;
  assign n2220 = state == 5'b11000;
  assign n2222 = n2404 + 28'b0000000000000000000000000100;
  assign n2224 = n2409 + 26'b00000000000000000000000010;
  assign n2225 = {14'b0, count};  // uext
  assign n2226 = {14'b0, maxcount};  // uext
  assign n2227 = $signed(n2225) < $signed(n2226);
  assign n2228 = {14'b0, count};  // uext
  assign n2230 = n2228 + 32'b00000000000000000000000000000010;
  assign n2231 = n2230[17:0];  // trunc
  assign n2232 = {29'b0, savetype_counter};  // uext
  assign n2234 = n2232 + 32'b00000000000000000000000000000001;
  assign n2235 = n2234[2:0];  // trunc
  assign n2238 = n2227 ? 1'b1 : 1'b0;
  assign n2240 = n2250 ? 1'b1 : n2412;
  assign n2241 = n2227 ? savetype_counter : n2235;
  assign n2244 = n2227 ? 5'b10111 : 5'b10110;
  assign n2245 = n2253 ? n2231 : count;
  assign n2246 = save_busreaddone ? n2222 : n2404;
  assign n2247 = save_busreaddone ? n2224 : n2409;
  assign n2249 = save_busreaddone ? n2238 : 1'b0;
  assign n2250 = n2227 & save_busreaddone;
  assign n2251 = save_busreaddone ? n2241 : savetype_counter;
  assign n2252 = save_busreaddone ? n2244 : state;
  assign n2253 = n2227 & save_busreaddone;
  assign n2255 = state == 5'b11001;
  assign n2256 = {n2255, n2220, n2208, n2197, n2161, n2126, n2104, n2088, n2050, n2035, n2024, n1974, n1944, n1934, n1896, n1865, n1821, n1787, n1754, n1713, n1702, n1675, n1629, n1621, n1589, n1586};
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2259 = 1'b0;
      26'b01000000000000000000000000: n2259 = 1'b0;
      26'b00100000000000000000000000: n2259 = 1'b0;
      26'b00010000000000000000000000: n2259 = n2176;
      26'b00001000000000000000000000: n2259 = 1'b0;
      26'b00000100000000000000000000: n2259 = 1'b0;
      26'b00000010000000000000000000: n2259 = 1'b0;
      26'b00000001000000000000000000: n2259 = 1'b0;
      26'b00000000100000000000000000: n2259 = 1'b0;
      26'b00000000010000000000000000: n2259 = 1'b0;
      26'b00000000001000000000000000: n2259 = 1'b0;
      26'b00000000000100000000000000: n2259 = 1'b0;
      26'b00000000000010000000000000: n2259 = 1'b0;
      26'b00000000000001000000000000: n2259 = 1'b0;
      26'b00000000000000100000000000: n2259 = 1'b0;
      26'b00000000000000010000000000: n2259 = 1'b0;
      26'b00000000000000001000000000: n2259 = 1'b0;
      26'b00000000000000000100000000: n2259 = 1'b0;
      26'b00000000000000000010000000: n2259 = 1'b0;
      26'b00000000000000000001000000: n2259 = 1'b0;
      26'b00000000000000000000100000: n2259 = 1'b0;
      26'b00000000000000000000010000: n2259 = 1'b0;
      26'b00000000000000000000001000: n2259 = 1'b0;
      26'b00000000000000000000000100: n2259 = n1611;
      26'b00000000000000000000000010: n2259 = 1'b0;
      26'b00000000000000000000000001: n2259 = 1'b0;
      default: n2259 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2263 = 1'b0;
      26'b01000000000000000000000000: n2263 = 1'b0;
      26'b00100000000000000000000000: n2263 = 1'b0;
      26'b00010000000000000000000000: n2263 = n2179;
      26'b00001000000000000000000000: n2263 = 1'b0;
      26'b00000100000000000000000000: n2263 = 1'b0;
      26'b00000010000000000000000000: n2263 = 1'b0;
      26'b00000001000000000000000000: n2263 = 1'b0;
      26'b00000000100000000000000000: n2263 = 1'b0;
      26'b00000000010000000000000000: n2263 = 1'b0;
      26'b00000000001000000000000000: n2263 = 1'b0;
      26'b00000000000100000000000000: n2263 = 1'b0;
      26'b00000000000010000000000000: n2263 = 1'b0;
      26'b00000000000001000000000000: n2263 = 1'b0;
      26'b00000000000000100000000000: n2263 = 1'b0;
      26'b00000000000000010000000000: n2263 = 1'b0;
      26'b00000000000000001000000000: n2263 = 1'b0;
      26'b00000000000000000100000000: n2263 = 1'b0;
      26'b00000000000000000010000000: n2263 = 1'b0;
      26'b00000000000000000001000000: n2263 = 1'b0;
      26'b00000000000000000000100000: n2263 = 1'b0;
      26'b00000000000000000000010000: n2263 = 1'b0;
      26'b00000000000000000000001000: n2263 = 1'b0;
      26'b00000000000000000000000100: n2263 = 1'b0;
      26'b00000000000000000000000010: n2263 = 1'b0;
      26'b00000000000000000000000001: n2263 = 1'b0;
      default: n2263 = 1'bX;
    endcase
  assign n2265 = esc_n1447_o [31:0]; // extract
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2267 = n2265;
      26'b01000000000000000000000000: n2267 = n2265;
      26'b00100000000000000000000000: n2267 = n2265;
      26'b00010000000000000000000000: n2267 = n2265;
      26'b00001000000000000000000000: n2267 = n2265;
      26'b00000100000000000000000000: n2267 = n2265;
      26'b00000010000000000000000000: n2267 = n2265;
      26'b00000001000000000000000000: n2267 = n2265;
      26'b00000000100000000000000000: n2267 = n2043;
      26'b00000000010000000000000000: n2267 = n2028;
      26'b00000000001000000000000000: n2267 = n2265;
      26'b00000000000100000000000000: n2267 = n2265;
      26'b00000000000010000000000000: n2267 = n2265;
      26'b00000000000001000000000000: n2267 = n2265;
      26'b00000000000000100000000000: n2267 = n2265;
      26'b00000000000000010000000000: n2267 = n2265;
      26'b00000000000000001000000000: n2267 = n2265;
      26'b00000000000000000100000000: n2267 = n2265;
      26'b00000000000000000010000000: n2267 = n2265;
      26'b00000000000000000001000000: n2267 = n2265;
      26'b00000000000000000000100000: n2267 = n2265;
      26'b00000000000000000000010000: n2267 = n2265;
      26'b00000000000000000000001000: n2267 = n2265;
      26'b00000000000000000000000100: n2267 = n2265;
      26'b00000000000000000000000010: n2267 = n2265;
      26'b00000000000000000000000001: n2267 = n2265;
      default: n2267 = 32'bX;
    endcase
  assign n2268 = n1664[27:0]; // extract
  assign n2269 = n1987[27:0]; // extract
  assign n2270 = esc_n1447_o [91:64]; // extract
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2272 = n2270;
      26'b01000000000000000000000000: n2272 = n2270;
      26'b00100000000000000000000000: n2272 = n2270;
      26'b00010000000000000000000000: n2272 = n2270;
      26'b00001000000000000000000000: n2272 = n2270;
      26'b00000100000000000000000000: n2272 = n2270;
      26'b00000010000000000000000000: n2272 = n2270;
      26'b00000001000000000000000000: n2272 = n2065;
      26'b00000000100000000000000000: n2272 = n2045;
      26'b00000000010000000000000000: n2272 = n2270;
      26'b00000000001000000000000000: n2272 = n2269;
      26'b00000000000100000000000000: n2272 = n2270;
      26'b00000000000010000000000000: n2272 = n2270;
      26'b00000000000001000000000000: n2272 = n2270;
      26'b00000000000000100000000000: n2272 = n2270;
      26'b00000000000000010000000000: n2272 = n2270;
      26'b00000000000000001000000000: n2272 = n2270;
      26'b00000000000000000100000000: n2272 = n2270;
      26'b00000000000000000010000000: n2272 = n1728;
      26'b00000000000000000001000000: n2272 = n2270;
      26'b00000000000000000000100000: n2272 = n1684;
      26'b00000000000000000000010000: n2272 = n2268;
      26'b00000000000000000000001000: n2272 = n2270;
      26'b00000000000000000000000100: n2272 = n2270;
      26'b00000000000000000000000010: n2272 = n2270;
      26'b00000000000000000000000001: n2272 = n2270;
      default: n2272 = 28'bX;
    endcase
  assign n2273 = n1664[28]; // extract
  assign n2274 = n1987[28]; // extract
  assign n2275 = esc_n1447_o [92]; // extract
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2277 = n2275;
      26'b01000000000000000000000000: n2277 = n2275;
      26'b00100000000000000000000000: n2277 = n2275;
      26'b00010000000000000000000000: n2277 = n2275;
      26'b00001000000000000000000000: n2277 = n2275;
      26'b00000100000000000000000000: n2277 = n2275;
      26'b00000010000000000000000000: n2277 = n2275;
      26'b00000001000000000000000000: n2277 = n2275;
      26'b00000000100000000000000000: n2277 = n2275;
      26'b00000000010000000000000000: n2277 = n2275;
      26'b00000000001000000000000000: n2277 = n2274;
      26'b00000000000100000000000000: n2277 = n2275;
      26'b00000000000010000000000000: n2277 = n2275;
      26'b00000000000001000000000000: n2277 = n2275;
      26'b00000000000000100000000000: n2277 = n2275;
      26'b00000000000000010000000000: n2277 = n2275;
      26'b00000000000000001000000000: n2277 = n2275;
      26'b00000000000000000100000000: n2277 = n2275;
      26'b00000000000000000010000000: n2277 = n2275;
      26'b00000000000000000001000000: n2277 = n2275;
      26'b00000000000000000000100000: n2277 = n2275;
      26'b00000000000000000000010000: n2277 = n2273;
      26'b00000000000000000000001000: n2277 = n2275;
      26'b00000000000000000000000100: n2277 = n2275;
      26'b00000000000000000000000010: n2277 = n2275;
      26'b00000000000000000000000001: n2277 = n2275;
      default: n2277 = 1'bX;
    endcase
  assign n2278 = n1664[29]; // extract
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2280 = 1'b0;
      26'b01000000000000000000000000: n2280 = 1'b0;
      26'b00100000000000000000000000: n2280 = 1'b0;
      26'b00010000000000000000000000: n2280 = 1'b0;
      26'b00001000000000000000000000: n2280 = 1'b0;
      26'b00000100000000000000000000: n2280 = 1'b0;
      26'b00000010000000000000000000: n2280 = 1'b0;
      26'b00000001000000000000000000: n2280 = 1'b0;
      26'b00000000100000000000000000: n2280 = n2046;
      26'b00000000010000000000000000: n2280 = n2029;
      26'b00000000001000000000000000: n2280 = 1'b0;
      26'b00000000000100000000000000: n2280 = 1'b0;
      26'b00000000000010000000000000: n2280 = 1'b0;
      26'b00000000000001000000000000: n2280 = 1'b0;
      26'b00000000000000100000000000: n2280 = 1'b0;
      26'b00000000000000010000000000: n2280 = 1'b0;
      26'b00000000000000001000000000: n2280 = 1'b0;
      26'b00000000000000000100000000: n2280 = 1'b0;
      26'b00000000000000000010000000: n2280 = n1729;
      26'b00000000000000000001000000: n2280 = 1'b0;
      26'b00000000000000000000100000: n2280 = n1685;
      26'b00000000000000000000010000: n2280 = n2278;
      26'b00000000000000000000001000: n2280 = 1'b0;
      26'b00000000000000000000000100: n2280 = 1'b0;
      26'b00000000000000000000000010: n2280 = 1'b0;
      26'b00000000000000000000000001: n2280 = 1'b0;
      default: n2280 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2282 = 1'b0;
      26'b01000000000000000000000000: n2282 = 1'b0;
      26'b00100000000000000000000000: n2282 = 1'b0;
      26'b00010000000000000000000000: n2282 = 1'b0;
      26'b00001000000000000000000000: n2282 = 1'b0;
      26'b00000100000000000000000000: n2282 = 1'b0;
      26'b00000010000000000000000000: n2282 = 1'b0;
      26'b00000001000000000000000000: n2282 = 1'b0;
      26'b00000000100000000000000000: n2282 = 1'b0;
      26'b00000000010000000000000000: n2282 = 1'b0;
      26'b00000000001000000000000000: n2282 = 1'b0;
      26'b00000000000100000000000000: n2282 = 1'b0;
      26'b00000000000010000000000000: n2282 = 1'b0;
      26'b00000000000001000000000000: n2282 = 1'b0;
      26'b00000000000000100000000000: n2282 = 1'b0;
      26'b00000000000000010000000000: n2282 = 1'b0;
      26'b00000000000000001000000000: n2282 = 1'b0;
      26'b00000000000000000100000000: n2282 = 1'b0;
      26'b00000000000000000010000000: n2282 = 1'b0;
      26'b00000000000000000001000000: n2282 = 1'b0;
      26'b00000000000000000000100000: n2282 = 1'b0;
      26'b00000000000000000000010000: n2282 = 1'b0;
      26'b00000000000000000000001000: n2282 = 1'b0;
      26'b00000000000000000000000100: n2282 = 1'b0;
      26'b00000000000000000000000010: n2282 = 1'b1;
      26'b00000000000000000000000001: n2282 = 1'b0;
      default: n2282 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2284 = n2401;
      26'b01000000000000000000000000: n2284 = n2401;
      26'b00100000000000000000000000: n2284 = n2401;
      26'b00010000000000000000000000: n2284 = n2181;
      26'b00001000000000000000000000: n2284 = n2401;
      26'b00000100000000000000000000: n2284 = n2401;
      26'b00000010000000000000000000: n2284 = n2401;
      26'b00000001000000000000000000: n2284 = n2401;
      26'b00000000100000000000000000: n2284 = n2401;
      26'b00000000010000000000000000: n2284 = n2401;
      26'b00000000001000000000000000: n2284 = n1989;
      26'b00000000000100000000000000: n2284 = n2401;
      26'b00000000000010000000000000: n2284 = n2401;
      26'b00000000000001000000000000: n2284 = n2401;
      26'b00000000000000100000000000: n2284 = n2401;
      26'b00000000000000010000000000: n2284 = n2401;
      26'b00000000000000001000000000: n2284 = n2401;
      26'b00000000000000000100000000: n2284 = n2401;
      26'b00000000000000000010000000: n2284 = n2401;
      26'b00000000000000000001000000: n2284 = n2401;
      26'b00000000000000000000100000: n2284 = n2401;
      26'b00000000000000000000010000: n2284 = n2401;
      26'b00000000000000000000001000: n2284 = n2401;
      26'b00000000000000000000000100: n2284 = n2401;
      26'b00000000000000000000000010: n2284 = n2401;
      26'b00000000000000000000000001: n2284 = n2401;
      default: n2284 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2286 = n2402;
      26'b01000000000000000000000000: n2286 = n2402;
      26'b00100000000000000000000000: n2286 = n2402;
      26'b00010000000000000000000000: n2286 = n2402;
      26'b00001000000000000000000000: n2286 = n2402;
      26'b00000100000000000000000000: n2286 = n2402;
      26'b00000010000000000000000000: n2286 = n2402;
      26'b00000001000000000000000000: n2286 = n2402;
      26'b00000000100000000000000000: n2286 = n2402;
      26'b00000000010000000000000000: n2286 = n2402;
      26'b00000000001000000000000000: n2286 = n2402;
      26'b00000000000100000000000000: n2286 = n2402;
      26'b00000000000010000000000000: n2286 = n1936;
      26'b00000000000001000000000000: n2286 = n2402;
      26'b00000000000000100000000000: n2286 = n2402;
      26'b00000000000000010000000000: n2286 = n2402;
      26'b00000000000000001000000000: n2286 = n2402;
      26'b00000000000000000100000000: n2286 = n2402;
      26'b00000000000000000010000000: n2286 = n2402;
      26'b00000000000000000001000000: n2286 = n2402;
      26'b00000000000000000000100000: n2286 = n2402;
      26'b00000000000000000000010000: n2286 = n1665;
      26'b00000000000000000000001000: n2286 = n2402;
      26'b00000000000000000000000100: n2286 = n2402;
      26'b00000000000000000000000010: n2286 = n2402;
      26'b00000000000000000000000001: n2286 = n2402;
      default: n2286 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2288 = n2403;
      26'b01000000000000000000000000: n2288 = n2403;
      26'b00100000000000000000000000: n2288 = n2403;
      26'b00010000000000000000000000: n2288 = n2183;
      26'b00001000000000000000000000: n2288 = n2403;
      26'b00000100000000000000000000: n2288 = n2403;
      26'b00000010000000000000000000: n2288 = n2403;
      26'b00000001000000000000000000: n2288 = n2403;
      26'b00000000100000000000000000: n2288 = n2403;
      26'b00000000010000000000000000: n2288 = n2403;
      26'b00000000001000000000000000: n2288 = n2013;
      26'b00000000000100000000000000: n2288 = n2403;
      26'b00000000000010000000000000: n2288 = n1938;
      26'b00000000000001000000000000: n2288 = n2403;
      26'b00000000000000100000000000: n2288 = n2403;
      26'b00000000000000010000000000: n2288 = n2403;
      26'b00000000000000001000000000: n2288 = n2403;
      26'b00000000000000000100000000: n2288 = n2403;
      26'b00000000000000000010000000: n2288 = n2403;
      26'b00000000000000000001000000: n2288 = n2403;
      26'b00000000000000000000100000: n2288 = n2403;
      26'b00000000000000000000010000: n2288 = n2403;
      26'b00000000000000000000001000: n2288 = n1623;
      26'b00000000000000000000000100: n2288 = n2403;
      26'b00000000000000000000000010: n2288 = n2403;
      26'b00000000000000000000000001: n2288 = n1576;
      default: n2288 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2290 = n2246;
      26'b01000000000000000000000000: n2290 = n2212;
      26'b00100000000000000000000000: n2290 = n2404;
      26'b00010000000000000000000000: n2290 = n2184;
      26'b00001000000000000000000000: n2290 = n2152;
      26'b00000100000000000000000000: n2290 = n2113;
      26'b00000010000000000000000000: n2290 = n2404;
      26'b00000001000000000000000000: n2290 = n2077;
      26'b00000000100000000000000000: n2290 = n2404;
      26'b00000000010000000000000000: n2290 = n2404;
      26'b00000000001000000000000000: n2290 = n2404;
      26'b00000000000100000000000000: n2290 = n2404;
      26'b00000000000010000000000000: n2290 = n2404;
      26'b00000000000001000000000000: n2290 = n1912;
      26'b00000000000000100000000000: n2290 = n1868;
      26'b00000000000000010000000000: n2290 = n1843;
      26'b00000000000000001000000000: n2290 = n2404;
      26'b00000000000000000100000000: n2290 = n2404;
      26'b00000000000000000010000000: n2290 = n2404;
      26'b00000000000000000001000000: n2290 = n2404;
      26'b00000000000000000000100000: n2290 = n2404;
      26'b00000000000000000000010000: n2290 = n2404;
      26'b00000000000000000000001000: n2290 = n2404;
      26'b00000000000000000000000100: n2290 = n2404;
      26'b00000000000000000000000010: n2290 = n2404;
      26'b00000000000000000000000001: n2290 = n2404;
      default: n2290 = 28'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2292 = n2405;
      26'b01000000000000000000000000: n2292 = n2405;
      26'b00100000000000000000000000: n2292 = n2405;
      26'b00010000000000000000000000: n2292 = n2405;
      26'b00001000000000000000000000: n2292 = n2405;
      26'b00000100000000000000000000: n2292 = n2405;
      26'b00000010000000000000000000: n2292 = n2405;
      26'b00000001000000000000000000: n2292 = n2405;
      26'b00000000100000000000000000: n2292 = n2405;
      26'b00000000010000000000000000: n2292 = n2405;
      26'b00000000001000000000000000: n2292 = n1993;
      26'b00000000000100000000000000: n2292 = n2405;
      26'b00000000000010000000000000: n2292 = n2405;
      26'b00000000000001000000000000: n2292 = n2405;
      26'b00000000000000100000000000: n2292 = n2405;
      26'b00000000000000010000000000: n2292 = n2405;
      26'b00000000000000001000000000: n2292 = n2405;
      26'b00000000000000000100000000: n2292 = n2405;
      26'b00000000000000000010000000: n2292 = n2405;
      26'b00000000000000000001000000: n2292 = n2405;
      26'b00000000000000000000100000: n2292 = n2405;
      26'b00000000000000000000010000: n2292 = n1666;
      26'b00000000000000000000001000: n2292 = n2405;
      26'b00000000000000000000000100: n2292 = n2405;
      26'b00000000000000000000000010: n2292 = n2405;
      26'b00000000000000000000000001: n2292 = n2405;
      default: n2292 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2294 = n2406;
      26'b01000000000000000000000000: n2294 = n2213;
      26'b00100000000000000000000000: n2294 = n2199;
      26'b00010000000000000000000000: n2294 = n2406;
      26'b00001000000000000000000000: n2294 = n2406;
      26'b00000100000000000000000000: n2294 = n2114;
      26'b00000010000000000000000000: n2294 = n2091;
      26'b00000001000000000000000000: n2294 = n2406;
      26'b00000000100000000000000000: n2294 = n2406;
      26'b00000000010000000000000000: n2294 = n2406;
      26'b00000000001000000000000000: n2294 = n2406;
      26'b00000000000100000000000000: n2294 = n2406;
      26'b00000000000010000000000000: n2294 = n2406;
      26'b00000000000001000000000000: n2294 = n2406;
      26'b00000000000000100000000000: n2294 = n2406;
      26'b00000000000000010000000000: n2294 = n2406;
      26'b00000000000000001000000000: n2294 = n2406;
      26'b00000000000000000100000000: n2294 = n2406;
      26'b00000000000000000010000000: n2294 = n2406;
      26'b00000000000000000001000000: n2294 = n2406;
      26'b00000000000000000000100000: n2294 = n2406;
      26'b00000000000000000000010000: n2294 = n2406;
      26'b00000000000000000000001000: n2294 = n2406;
      26'b00000000000000000000000100: n2294 = n2406;
      26'b00000000000000000000000010: n2294 = n2406;
      26'b00000000000000000000000001: n2294 = n2406;
      default: n2294 = 32'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2297 = 1'b0;
      26'b01000000000000000000000000: n2297 = n2216;
      26'b00100000000000000000000000: n2297 = n2202;
      26'b00010000000000000000000000: n2297 = 1'b0;
      26'b00001000000000000000000000: n2297 = 1'b0;
      26'b00000100000000000000000000: n2297 = n2117;
      26'b00000010000000000000000000: n2297 = n2094;
      26'b00000001000000000000000000: n2297 = 1'b0;
      26'b00000000100000000000000000: n2297 = 1'b0;
      26'b00000000010000000000000000: n2297 = 1'b0;
      26'b00000000001000000000000000: n2297 = 1'b0;
      26'b00000000000100000000000000: n2297 = 1'b0;
      26'b00000000000010000000000000: n2297 = 1'b0;
      26'b00000000000001000000000000: n2297 = n1925;
      26'b00000000000000100000000000: n2297 = n1887;
      26'b00000000000000010000000000: n2297 = n1846;
      26'b00000000000000001000000000: n2297 = 1'b0;
      26'b00000000000000000100000000: n2297 = 1'b0;
      26'b00000000000000000010000000: n2297 = 1'b0;
      26'b00000000000000000001000000: n2297 = 1'b0;
      26'b00000000000000000000100000: n2297 = 1'b0;
      26'b00000000000000000000010000: n2297 = 1'b0;
      26'b00000000000000000000001000: n2297 = 1'b0;
      26'b00000000000000000000000100: n2297 = 1'b0;
      26'b00000000000000000000000010: n2297 = 1'b0;
      26'b00000000000000000000000001: n2297 = 1'b0;
      default: n2297 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2300 = n2408;
      26'b01000000000000000000000000: n2300 = n2408;
      26'b00100000000000000000000000: n2300 = n2408;
      26'b00010000000000000000000000: n2300 = n2408;
      26'b00001000000000000000000000: n2300 = n2408;
      26'b00000100000000000000000000: n2300 = n2408;
      26'b00000010000000000000000000: n2300 = n2408;
      26'b00000001000000000000000000: n2300 = n2408;
      26'b00000000100000000000000000: n2300 = n2408;
      26'b00000000010000000000000000: n2300 = n2408;
      26'b00000000001000000000000000: n2300 = n2408;
      26'b00000000000100000000000000: n2300 = n2408;
      26'b00000000000010000000000000: n2300 = n2408;
      26'b00000000000001000000000000: n2300 = n2408;
      26'b00000000000000100000000000: n2300 = n1889;
      26'b00000000000000010000000000: n2300 = n1847;
      26'b00000000000000001000000000: n2300 = n2408;
      26'b00000000000000000100000000: n2300 = n1777;
      26'b00000000000000000010000000: n2300 = n2408;
      26'b00000000000000000001000000: n2300 = n1704;
      26'b00000000000000000000100000: n2300 = n2408;
      26'b00000000000000000000010000: n2300 = n2408;
      26'b00000000000000000000001000: n2300 = n2408;
      26'b00000000000000000000000100: n2300 = n2408;
      26'b00000000000000000000000010: n2300 = n2408;
      26'b00000000000000000000000001: n2300 = n2408;
      default: n2300 = 64'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2302 = n2247;
      26'b01000000000000000000000000: n2302 = n2409;
      26'b00100000000000000000000000: n2302 = n2409;
      26'b00010000000000000000000000: n2302 = n2409;
      26'b00001000000000000000000000: n2302 = n2153;
      26'b00000100000000000000000000: n2302 = n2409;
      26'b00000010000000000000000000: n2302 = n2409;
      26'b00000001000000000000000000: n2302 = n2078;
      26'b00000000100000000000000000: n2302 = n2409;
      26'b00000000010000000000000000: n2302 = n2409;
      26'b00000000001000000000000000: n2302 = n1994;
      26'b00000000000100000000000000: n2302 = n1965;
      26'b00000000000010000000000000: n2302 = n2409;
      26'b00000000000001000000000000: n2302 = n1926;
      26'b00000000000000100000000000: n2302 = n2409;
      26'b00000000000000010000000000: n2302 = n1848;
      26'b00000000000000001000000000: n2302 = n1811;
      26'b00000000000000000100000000: n2302 = n2409;
      26'b00000000000000000010000000: n2302 = n1743;
      26'b00000000000000000001000000: n2302 = n2409;
      26'b00000000000000000000100000: n2302 = n2409;
      26'b00000000000000000000010000: n2302 = n1667;
      26'b00000000000000000000001000: n2302 = n2409;
      26'b00000000000000000000000100: n2302 = n2409;
      26'b00000000000000000000000010: n2302 = n2409;
      26'b00000000000000000000000001: n2302 = n2409;
      default: n2302 = 26'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2304 = n2410;
      26'b01000000000000000000000000: n2304 = n2410;
      26'b00100000000000000000000000: n2304 = n2410;
      26'b00010000000000000000000000: n2304 = n2410;
      26'b00001000000000000000000000: n2304 = n2410;
      26'b00000100000000000000000000: n2304 = n2410;
      26'b00000010000000000000000000: n2304 = n2410;
      26'b00000001000000000000000000: n2304 = n2410;
      26'b00000000100000000000000000: n2304 = n2410;
      26'b00000000010000000000000000: n2304 = n2410;
      26'b00000000001000000000000000: n2304 = n1996;
      26'b00000000000100000000000000: n2304 = n1966;
      26'b00000000000010000000000000: n2304 = n2410;
      26'b00000000000001000000000000: n2304 = n2410;
      26'b00000000000000100000000000: n2304 = n2410;
      26'b00000000000000010000000000: n2304 = n2410;
      26'b00000000000000001000000000: n2304 = n2410;
      26'b00000000000000000100000000: n2304 = n2410;
      26'b00000000000000000010000000: n2304 = n2410;
      26'b00000000000000000001000000: n2304 = n2410;
      26'b00000000000000000000100000: n2304 = n2410;
      26'b00000000000000000000010000: n2304 = n1668;
      26'b00000000000000000000001000: n2304 = n2410;
      26'b00000000000000000000000100: n2304 = n2410;
      26'b00000000000000000000000010: n2304 = n2410;
      26'b00000000000000000000000001: n2304 = n2410;
      default: n2304 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2307 = n2249;
      26'b01000000000000000000000000: n2307 = 1'b0;
      26'b00100000000000000000000000: n2307 = 1'b0;
      26'b00010000000000000000000000: n2307 = n2187;
      26'b00001000000000000000000000: n2307 = n2155;
      26'b00000100000000000000000000: n2307 = 1'b0;
      26'b00000010000000000000000000: n2307 = 1'b0;
      26'b00000001000000000000000000: n2307 = n2081;
      26'b00000000100000000000000000: n2307 = 1'b0;
      26'b00000000010000000000000000: n2307 = 1'b0;
      26'b00000000001000000000000000: n2307 = n2018;
      26'b00000000000100000000000000: n2307 = n1968;
      26'b00000000000010000000000000: n2307 = 1'b0;
      26'b00000000000001000000000000: n2307 = 1'b0;
      26'b00000000000000100000000000: n2307 = n1891;
      26'b00000000000000010000000000: n2307 = n1851;
      26'b00000000000000001000000000: n2307 = 1'b0;
      26'b00000000000000000100000000: n2307 = n1779;
      26'b00000000000000000010000000: n2307 = 1'b0;
      26'b00000000000000000001000000: n2307 = n1707;
      26'b00000000000000000000100000: n2307 = 1'b0;
      26'b00000000000000000000010000: n2307 = 1'b0;
      26'b00000000000000000000001000: n2307 = 1'b0;
      26'b00000000000000000000000100: n2307 = 1'b0;
      26'b00000000000000000000000010: n2307 = 1'b0;
      26'b00000000000000000000000001: n2307 = 1'b0;
      default: n2307 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2310 = n2240;
      26'b01000000000000000000000000: n2310 = n2412;
      26'b00100000000000000000000000: n2310 = n2204;
      26'b00010000000000000000000000: n2310 = n2189;
      26'b00001000000000000000000000: n2310 = n2146;
      26'b00000100000000000000000000: n2310 = n2412;
      26'b00000010000000000000000000: n2310 = n2096;
      26'b00000001000000000000000000: n2310 = n2083;
      26'b00000000100000000000000000: n2310 = n2412;
      26'b00000000010000000000000000: n2310 = n2031;
      26'b00000000001000000000000000: n2310 = n2019;
      26'b00000000000100000000000000: n2310 = n1969;
      26'b00000000000010000000000000: n2310 = n1940;
      26'b00000000000001000000000000: n2310 = n1928;
      26'b00000000000000100000000000: n2310 = n1892;
      26'b00000000000000010000000000: n2310 = n1853;
      26'b00000000000000001000000000: n2310 = n1813;
      26'b00000000000000000100000000: n2310 = n1780;
      26'b00000000000000000010000000: n2310 = n1745;
      26'b00000000000000000001000000: n2310 = n1709;
      26'b00000000000000000000100000: n2310 = n2412;
      26'b00000000000000000000010000: n2310 = n2412;
      26'b00000000000000000000001000: n2310 = n2412;
      26'b00000000000000000000000100: n2310 = n2412;
      26'b00000000000000000000000010: n2310 = n2412;
      26'b00000000000000000000000001: n2310 = n2412;
      default: n2310 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2313 = 8'b11111111;
      26'b01000000000000000000000000: n2313 = 8'b11111111;
      26'b00100000000000000000000000: n2313 = 8'b11111111;
      26'b00010000000000000000000000: n2313 = 8'b11111111;
      26'b00001000000000000000000000: n2313 = 8'b11111111;
      26'b00000100000000000000000000: n2313 = 8'b11111111;
      26'b00000010000000000000000000: n2313 = 8'b11111111;
      26'b00000001000000000000000000: n2313 = 8'b11111111;
      26'b00000000100000000000000000: n2313 = 8'b11111111;
      26'b00000000010000000000000000: n2313 = 8'b11111111;
      26'b00000000001000000000000000: n2313 = 8'b11111111;
      26'b00000000000100000000000000: n2313 = 8'b11111111;
      26'b00000000000010000000000000: n2313 = 8'b11111111;
      26'b00000000000001000000000000: n2313 = 8'b11111111;
      26'b00000000000000100000000000: n2313 = 8'b11111111;
      26'b00000000000000010000000000: n2313 = n1855;
      26'b00000000000000001000000000: n2313 = 8'b11111111;
      26'b00000000000000000100000000: n2313 = 8'b11111111;
      26'b00000000000000000010000000: n2313 = 8'b11111111;
      26'b00000000000000000001000000: n2313 = 8'b11111111;
      26'b00000000000000000000100000: n2313 = 8'b11111111;
      26'b00000000000000000000010000: n2313 = 8'b11111111;
      26'b00000000000000000000001000: n2313 = 8'b11111111;
      26'b00000000000000000000000100: n2313 = 8'b11111111;
      26'b00000000000000000000000010: n2313 = 8'b11111111;
      26'b00000000000000000000000001: n2313 = 8'b11111111;
      default: n2313 = 8'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2317 = n2251;
      26'b01000000000000000000000000: n2317 = savetype_counter;
      26'b00100000000000000000000000: n2317 = savetype_counter;
      26'b00010000000000000000000000: n2317 = savetype_counter;
      26'b00001000000000000000000000: n2317 = savetype_counter;
      26'b00000100000000000000000000: n2317 = savetype_counter;
      26'b00000010000000000000000000: n2317 = savetype_counter;
      26'b00000001000000000000000000: n2317 = savetype_counter;
      26'b00000000100000000000000000: n2317 = savetype_counter;
      26'b00000000010000000000000000: n2317 = savetype_counter;
      26'b00000000001000000000000000: n2317 = savetype_counter;
      26'b00000000000100000000000000: n2317 = savetype_counter;
      26'b00000000000010000000000000: n2317 = savetype_counter;
      26'b00000000000001000000000000: n2317 = n1929;
      26'b00000000000000100000000000: n2317 = savetype_counter;
      26'b00000000000000010000000000: n2317 = savetype_counter;
      26'b00000000000000001000000000: n2317 = savetype_counter;
      26'b00000000000000000100000000: n2317 = savetype_counter;
      26'b00000000000000000010000000: n2317 = savetype_counter;
      26'b00000000000000000001000000: n2317 = savetype_counter;
      26'b00000000000000000000100000: n2317 = savetype_counter;
      26'b00000000000000000000010000: n2317 = savetype_counter;
      26'b00000000000000000000001000: n2317 = savetype_counter;
      26'b00000000000000000000000100: n2317 = savetype_counter;
      26'b00000000000000000000000010: n2317 = savetype_counter;
      26'b00000000000000000000000001: n2317 = 3'b000;
      default: n2317 = 3'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2320 = regdefault_counter;
      26'b01000000000000000000000000: n2320 = regdefault_counter;
      26'b00100000000000000000000000: n2320 = regdefault_counter;
      26'b00010000000000000000000000: n2320 = regdefault_counter;
      26'b00001000000000000000000000: n2320 = regdefault_counter;
      26'b00000100000000000000000000: n2320 = regdefault_counter;
      26'b00000010000000000000000000: n2320 = regdefault_counter;
      26'b00000001000000000000000000: n2320 = regdefault_counter;
      26'b00000000100000000000000000: n2320 = regdefault_counter;
      26'b00000000010000000000000000: n2320 = regdefault_counter;
      26'b00000000001000000000000000: n2320 = regdefault_counter;
      26'b00000000000100000000000000: n2320 = regdefault_counter;
      26'b00000000000010000000000000: n2320 = regdefault_counter;
      26'b00000000000001000000000000: n2320 = regdefault_counter;
      26'b00000000000000100000000000: n2320 = regdefault_counter;
      26'b00000000000000010000000000: n2320 = regdefault_counter;
      26'b00000000000000001000000000: n2320 = regdefault_counter;
      26'b00000000000000000100000000: n2320 = regdefault_counter;
      26'b00000000000000000010000000: n2320 = regdefault_counter;
      26'b00000000000000000001000000: n2320 = regdefault_counter;
      26'b00000000000000000000100000: n2320 = regdefault_counter;
      26'b00000000000000000000010000: n2320 = regdefault_counter;
      26'b00000000000000000000001000: n2320 = regdefault_counter;
      26'b00000000000000000000000100: n2320 = n1612;
      26'b00000000000000000000000010: n2320 = 3'b000;
      26'b00000000000000000000000001: n2320 = regdefault_counter;
      default: n2320 = 3'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2323 = n2252;
      26'b01000000000000000000000000: n2323 = n2218;
      26'b00100000000000000000000000: n2323 = n2206;
      26'b00010000000000000000000000: n2323 = n2192;
      26'b00001000000000000000000000: n2323 = n2157;
      26'b00000100000000000000000000: n2323 = n2119;
      26'b00000010000000000000000000: n2323 = n2098;
      26'b00000001000000000000000000: n2323 = n2084;
      26'b00000000100000000000000000: n2323 = n2048;
      26'b00000000010000000000000000: n2323 = n2033;
      26'b00000000001000000000000000: n2323 = n2020;
      26'b00000000000100000000000000: n2323 = n1970;
      26'b00000000000010000000000000: n2323 = n1942;
      26'b00000000000001000000000000: n2323 = n1930;
      26'b00000000000000100000000000: n2323 = n1893;
      26'b00000000000000010000000000: n2323 = n1858;
      26'b00000000000000001000000000: n2323 = n1814;
      26'b00000000000000000100000000: n2323 = n1781;
      26'b00000000000000000010000000: n2323 = n1746;
      26'b00000000000000000001000000: n2323 = n1711;
      26'b00000000000000000000100000: n2323 = n1697;
      26'b00000000000000000000010000: n2323 = n1669;
      26'b00000000000000000000001000: n2323 = n1625;
      26'b00000000000000000000000100: n2323 = n1614;
      26'b00000000000000000000000010: n2323 = 5'b00010;
      26'b00000000000000000000000001: n2323 = n1578;
      default: n2323 = 5'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2325 = n2245;
      26'b01000000000000000000000000: n2325 = count;
      26'b00100000000000000000000000: n2325 = count;
      26'b00010000000000000000000000: n2325 = n2194;
      26'b00001000000000000000000000: n2325 = n2150;
      26'b00000100000000000000000000: n2325 = count;
      26'b00000010000000000000000000: n2325 = count;
      26'b00000001000000000000000000: n2325 = n2085;
      26'b00000000100000000000000000: n2325 = count;
      26'b00000000010000000000000000: n2325 = count;
      26'b00000000001000000000000000: n2325 = n2008;
      26'b00000000000100000000000000: n2325 = count;
      26'b00000000000010000000000000: n2325 = count;
      26'b00000000000001000000000000: n2325 = n1920;
      26'b00000000000000100000000000: n2325 = count;
      26'b00000000000000010000000000: n2325 = n1860;
      26'b00000000000000001000000000: n2325 = n1804;
      26'b00000000000000000100000000: n2325 = count;
      26'b00000000000000000010000000: n2325 = n1747;
      26'b00000000000000000001000000: n2325 = count;
      26'b00000000000000000000100000: n2325 = count;
      26'b00000000000000000000010000: n2325 = n1670;
      26'b00000000000000000000001000: n2325 = count;
      26'b00000000000000000000000100: n2325 = count;
      26'b00000000000000000000000010: n2325 = count;
      26'b00000000000000000000000001: n2325 = count;
      default: n2325 = 18'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2327 = maxcount;
      26'b01000000000000000000000000: n2327 = maxcount;
      26'b00100000000000000000000000: n2327 = maxcount;
      26'b00010000000000000000000000: n2327 = n2195;
      26'b00001000000000000000000000: n2327 = maxcount;
      26'b00000100000000000000000000: n2327 = maxcount;
      26'b00000010000000000000000000: n2327 = maxcount;
      26'b00000001000000000000000000: n2327 = maxcount;
      26'b00000000100000000000000000: n2327 = maxcount;
      26'b00000000010000000000000000: n2327 = maxcount;
      26'b00000000001000000000000000: n2327 = maxcount;
      26'b00000000000100000000000000: n2327 = maxcount;
      26'b00000000000010000000000000: n2327 = maxcount;
      26'b00000000000001000000000000: n2327 = maxcount;
      26'b00000000000000100000000000: n2327 = maxcount;
      26'b00000000000000010000000000: n2327 = n1861;
      26'b00000000000000001000000000: n2327 = maxcount;
      26'b00000000000000000100000000: n2327 = maxcount;
      26'b00000000000000000010000000: n2327 = maxcount;
      26'b00000000000000000001000000: n2327 = maxcount;
      26'b00000000000000000000100000: n2327 = maxcount;
      26'b00000000000000000000010000: n2327 = maxcount;
      26'b00000000000000000000001000: n2327 = maxcount;
      26'b00000000000000000000000100: n2327 = maxcount;
      26'b00000000000000000000000010: n2327 = maxcount;
      26'b00000000000000000000000001: n2327 = maxcount;
      default: n2327 = 18'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2329 = settle;
      26'b01000000000000000000000000: n2329 = settle;
      26'b00100000000000000000000000: n2329 = settle;
      26'b00010000000000000000000000: n2329 = settle;
      26'b00001000000000000000000000: n2329 = settle;
      26'b00000100000000000000000000: n2329 = settle;
      26'b00000010000000000000000000: n2329 = settle;
      26'b00000001000000000000000000: n2329 = settle;
      26'b00000000100000000000000000: n2329 = settle;
      26'b00000000010000000000000000: n2329 = settle;
      26'b00000000001000000000000000: n2329 = settle;
      26'b00000000000100000000000000: n2329 = n1972;
      26'b00000000000010000000000000: n2329 = settle;
      26'b00000000000001000000000000: n2329 = settle;
      26'b00000000000000100000000000: n2329 = settle;
      26'b00000000000000010000000000: n2329 = settle;
      26'b00000000000000001000000000: n2329 = settle;
      26'b00000000000000000100000000: n2329 = settle;
      26'b00000000000000000010000000: n2329 = settle;
      26'b00000000000000000001000000: n2329 = settle;
      26'b00000000000000000000100000: n2329 = settle;
      26'b00000000000000000000010000: n2329 = n1672;
      26'b00000000000000000000001000: n2329 = n1627;
      26'b00000000000000000000000100: n2329 = settle;
      26'b00000000000000000000000010: n2329 = settle;
      26'b00000000000000000000000001: n2329 = n1579;
      default: n2329 = 7'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2331 = registerram_addr_r;
      26'b01000000000000000000000000: n2331 = registerram_addr_r;
      26'b00100000000000000000000000: n2331 = registerram_addr_r;
      26'b00010000000000000000000000: n2331 = registerram_addr_r;
      26'b00001000000000000000000000: n2331 = registerram_addr_r;
      26'b00000100000000000000000000: n2331 = registerram_addr_r;
      26'b00000010000000000000000000: n2331 = registerram_addr_r;
      26'b00000001000000000000000000: n2331 = registerram_addr_r;
      26'b00000000100000000000000000: n2331 = registerram_addr_r;
      26'b00000000010000000000000000: n2331 = registerram_addr_r;
      26'b00000000001000000000000000: n2331 = registerram_addr_r;
      26'b00000000000100000000000000: n2331 = registerram_addr_r;
      26'b00000000000010000000000000: n2331 = registerram_addr_r;
      26'b00000000000001000000000000: n2331 = registerram_addr_r;
      26'b00000000000000100000000000: n2331 = registerram_addr_r;
      26'b00000000000000010000000000: n2331 = registerram_addr_r;
      26'b00000000000000001000000000: n2331 = n1805;
      26'b00000000000000000100000000: n2331 = n1770;
      26'b00000000000000000010000000: n2331 = n1748;
      26'b00000000000000000001000000: n2331 = registerram_addr_r;
      26'b00000000000000000000100000: n2331 = registerram_addr_r;
      26'b00000000000000000000010000: n2331 = registerram_addr_r;
      26'b00000000000000000000001000: n2331 = registerram_addr_r;
      26'b00000000000000000000000100: n2331 = registerram_addr_r;
      26'b00000000000000000000000010: n2331 = registerram_addr_r;
      26'b00000000000000000000000001: n2331 = registerram_addr_r;
      default: n2331 = 8'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2333 = registerram_addr_w;
      26'b01000000000000000000000000: n2333 = registerram_addr_w;
      26'b00100000000000000000000000: n2333 = registerram_addr_w;
      26'b00010000000000000000000000: n2333 = registerram_addr_w;
      26'b00001000000000000000000000: n2333 = n2151;
      26'b00000100000000000000000000: n2333 = n2120;
      26'b00000010000000000000000000: n2333 = registerram_addr_w;
      26'b00000001000000000000000000: n2333 = n2086;
      26'b00000000100000000000000000: n2333 = registerram_addr_w;
      26'b00000000010000000000000000: n2333 = registerram_addr_w;
      26'b00000000001000000000000000: n2333 = registerram_addr_w;
      26'b00000000000100000000000000: n2333 = registerram_addr_w;
      26'b00000000000010000000000000: n2333 = registerram_addr_w;
      26'b00000000000001000000000000: n2333 = registerram_addr_w;
      26'b00000000000000100000000000: n2333 = registerram_addr_w;
      26'b00000000000000010000000000: n2333 = registerram_addr_w;
      26'b00000000000000001000000000: n2333 = registerram_addr_w;
      26'b00000000000000000100000000: n2333 = registerram_addr_w;
      26'b00000000000000000010000000: n2333 = registerram_addr_w;
      26'b00000000000000000001000000: n2333 = registerram_addr_w;
      26'b00000000000000000000100000: n2333 = registerram_addr_w;
      26'b00000000000000000000010000: n2333 = registerram_addr_w;
      26'b00000000000000000000001000: n2333 = registerram_addr_w;
      26'b00000000000000000000000100: n2333 = n1615;
      26'b00000000000000000000000010: n2333 = registerram_addr_w;
      26'b00000000000000000000000001: n2333 = n1580;
      default: n2333 = 8'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2335 = registerram_datain;
      26'b01000000000000000000000000: n2335 = registerram_datain;
      26'b00100000000000000000000000: n2335 = registerram_datain;
      26'b00010000000000000000000000: n2335 = registerram_datain;
      26'b00001000000000000000000000: n2335 = registerram_datain;
      26'b00000100000000000000000000: n2335 = n2121;
      26'b00000010000000000000000000: n2335 = n2099;
      26'b00000001000000000000000000: n2335 = registerram_datain;
      26'b00000000100000000000000000: n2335 = registerram_datain;
      26'b00000000010000000000000000: n2335 = registerram_datain;
      26'b00000000001000000000000000: n2335 = registerram_datain;
      26'b00000000000100000000000000: n2335 = registerram_datain;
      26'b00000000000010000000000000: n2335 = registerram_datain;
      26'b00000000000001000000000000: n2335 = registerram_datain;
      26'b00000000000000100000000000: n2335 = registerram_datain;
      26'b00000000000000010000000000: n2335 = registerram_datain;
      26'b00000000000000001000000000: n2335 = registerram_datain;
      26'b00000000000000000100000000: n2335 = registerram_datain;
      26'b00000000000000000010000000: n2335 = registerram_datain;
      26'b00000000000000000001000000: n2335 = registerram_datain;
      26'b00000000000000000000100000: n2335 = registerram_datain;
      26'b00000000000000000000010000: n2335 = registerram_datain;
      26'b00000000000000000000001000: n2335 = registerram_datain;
      26'b00000000000000000000000100: n2335 = n1616;
      26'b00000000000000000000000010: n2335 = registerram_datain;
      26'b00000000000000000000000001: n2335 = n1581;
      default: n2335 = 32'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2338 = 4'b0000;
      26'b01000000000000000000000000: n2338 = 4'b0000;
      26'b00100000000000000000000000: n2338 = 4'b0000;
      26'b00010000000000000000000000: n2338 = 4'b0000;
      26'b00001000000000000000000000: n2338 = 4'b0000;
      26'b00000100000000000000000000: n2338 = n2124;
      26'b00000010000000000000000000: n2338 = n2102;
      26'b00000001000000000000000000: n2338 = 4'b0000;
      26'b00000000100000000000000000: n2338 = 4'b0000;
      26'b00000000010000000000000000: n2338 = 4'b0000;
      26'b00000000001000000000000000: n2338 = 4'b0000;
      26'b00000000000100000000000000: n2338 = 4'b0000;
      26'b00000000000010000000000000: n2338 = 4'b0000;
      26'b00000000000001000000000000: n2338 = 4'b0000;
      26'b00000000000000100000000000: n2338 = 4'b0000;
      26'b00000000000000010000000000: n2338 = 4'b0000;
      26'b00000000000000001000000000: n2338 = 4'b0000;
      26'b00000000000000000100000000: n2338 = 4'b0000;
      26'b00000000000000000010000000: n2338 = 4'b0000;
      26'b00000000000000000001000000: n2338 = 4'b0000;
      26'b00000000000000000000100000: n2338 = 4'b0000;
      26'b00000000000000000000010000: n2338 = 4'b0000;
      26'b00000000000000000000001000: n2338 = 4'b0000;
      26'b00000000000000000000000100: n2338 = n1619;
      26'b00000000000000000000000010: n2338 = 4'b0000;
      26'b00000000000000000000000001: n2338 = n1583;
      default: n2338 = 4'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2342 = 1'b0;
      26'b01000000000000000000000000: n2342 = 1'b0;
      26'b00100000000000000000000000: n2342 = 1'b0;
      26'b00010000000000000000000000: n2342 = 1'b0;
      26'b00001000000000000000000000: n2342 = 1'b0;
      26'b00000100000000000000000000: n2342 = 1'b0;
      26'b00000010000000000000000000: n2342 = 1'b0;
      26'b00000001000000000000000000: n2342 = 1'b0;
      26'b00000000100000000000000000: n2342 = 1'b0;
      26'b00000000010000000000000000: n2342 = 1'b0;
      26'b00000000001000000000000000: n2342 = 1'b0;
      26'b00000000000100000000000000: n2342 = 1'b0;
      26'b00000000000010000000000000: n2342 = 1'b0;
      26'b00000000000001000000000000: n2342 = 1'b0;
      26'b00000000000000100000000000: n2342 = 1'b0;
      26'b00000000000000010000000000: n2342 = 1'b0;
      26'b00000000000000001000000000: n2342 = n1818;
      26'b00000000000000000100000000: n2342 = n1784;
      26'b00000000000000000010000000: n2342 = n1750;
      26'b00000000000000000001000000: n2342 = 1'b0;
      26'b00000000000000000000100000: n2342 = 1'b0;
      26'b00000000000000000000010000: n2342 = 1'b0;
      26'b00000000000000000000001000: n2342 = 1'b0;
      26'b00000000000000000000000100: n2342 = 1'b0;
      26'b00000000000000000000000010: n2342 = 1'b0;
      26'b00000000000000000000000001: n2342 = 1'b0;
      default: n2342 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2345 = internal_databuffer;
      26'b01000000000000000000000000: n2345 = internal_databuffer;
      26'b00100000000000000000000000: n2345 = internal_databuffer;
      26'b00010000000000000000000000: n2345 = internal_databuffer;
      26'b00001000000000000000000000: n2345 = internal_databuffer;
      26'b00000100000000000000000000: n2345 = internal_databuffer;
      26'b00000010000000000000000000: n2345 = internal_databuffer;
      26'b00000001000000000000000000: n2345 = internal_databuffer;
      26'b00000000100000000000000000: n2345 = internal_databuffer;
      26'b00000000010000000000000000: n2345 = internal_databuffer;
      26'b00000000001000000000000000: n2345 = internal_databuffer;
      26'b00000000000100000000000000: n2345 = internal_databuffer;
      26'b00000000000010000000000000: n2345 = internal_databuffer;
      26'b00000000000001000000000000: n2345 = internal_databuffer;
      26'b00000000000000100000000000: n2345 = internal_databuffer;
      26'b00000000000000010000000000: n2345 = internal_databuffer;
      26'b00000000000000001000000000: n2345 = internal_databuffer;
      26'b00000000000000000100000000: n2345 = internal_databuffer;
      26'b00000000000000000010000000: n2345 = internal_databuffer;
      26'b00000000000000000001000000: n2345 = internal_databuffer;
      26'b00000000000000000000100000: n2345 = n1699;
      26'b00000000000000000000010000: n2345 = internal_databuffer;
      26'b00000000000000000000001000: n2345 = internal_databuffer;
      26'b00000000000000000000000100: n2345 = internal_databuffer;
      26'b00000000000000000000000010: n2345 = internal_databuffer;
      26'b00000000000000000000000001: n2345 = internal_databuffer;
      default: n2345 = 64'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2347 = first_dword;
      26'b01000000000000000000000000: n2347 = first_dword;
      26'b00100000000000000000000000: n2347 = first_dword;
      26'b00010000000000000000000000: n2347 = first_dword;
      26'b00001000000000000000000000: n2347 = first_dword;
      26'b00000100000000000000000000: n2347 = first_dword;
      26'b00000010000000000000000000: n2347 = first_dword;
      26'b00000001000000000000000000: n2347 = first_dword;
      26'b00000000100000000000000000: n2347 = first_dword;
      26'b00000000010000000000000000: n2347 = first_dword;
      26'b00000000001000000000000000: n2347 = first_dword;
      26'b00000000000100000000000000: n2347 = first_dword;
      26'b00000000000010000000000000: n2347 = first_dword;
      26'b00000000000001000000000000: n2347 = n1922;
      26'b00000000000000100000000000: n2347 = n1884;
      26'b00000000000000010000000000: n2347 = n1863;
      26'b00000000000000001000000000: n2347 = n1810;
      26'b00000000000000000100000000: n2347 = n1775;
      26'b00000000000000000010000000: n2347 = n1752;
      26'b00000000000000000001000000: n2347 = first_dword;
      26'b00000000000000000000100000: n2347 = n1693;
      26'b00000000000000000000010000: n2347 = n1673;
      26'b00000000000000000000001000: n2347 = first_dword;
      26'b00000000000000000000000100: n2347 = first_dword;
      26'b00000000000000000000000010: n2347 = first_dword;
      26'b00000000000000000000000001: n2347 = first_dword;
      default: n2347 = 1'bX;
    endcase
  always @*
    case (n2256)
      26'b10000000000000000000000000: n2349 = header_amount;
      26'b01000000000000000000000000: n2349 = header_amount;
      26'b00100000000000000000000000: n2349 = header_amount;
      26'b00010000000000000000000000: n2349 = header_amount;
      26'b00001000000000000000000000: n2349 = header_amount;
      26'b00000100000000000000000000: n2349 = header_amount;
      26'b00000010000000000000000000: n2349 = header_amount;
      26'b00000001000000000000000000: n2349 = header_amount;
      26'b00000000100000000000000000: n2349 = header_amount;
      26'b00000000010000000000000000: n2349 = header_amount;
      26'b00000000001000000000000000: n2349 = n2009;
      26'b00000000000100000000000000: n2349 = header_amount;
      26'b00000000000010000000000000: n2349 = header_amount;
      26'b00000000000001000000000000: n2349 = header_amount;
      26'b00000000000000100000000000: n2349 = header_amount;
      26'b00000000000000010000000000: n2349 = header_amount;
      26'b00000000000000001000000000: n2349 = header_amount;
      26'b00000000000000000100000000: n2349 = header_amount;
      26'b00000000000000000010000000: n2349 = header_amount;
      26'b00000000000000000001000000: n2349 = header_amount;
      26'b00000000000000000000100000: n2349 = header_amount;
      26'b00000000000000000000010000: n2349 = header_amount;
      26'b00000000000000000000001000: n2349 = header_amount;
      26'b00000000000000000000000100: n2349 = header_amount;
      26'b00000000000000000000000010: n2349 = header_amount;
      26'b00000000000000000000000001: n2349 = n1584;
      default: n2349 = 32'bX;
    endcase
  assign n2352 = {n2280, n2277, n2272};
  assign n2389 = {gregisterram_n4_registerram_dout_single, gregisterram_n3_registerram_dout_single, gregisterram_n2_registerram_dout_single, gregisterram_n1_registerram_dout_single};
  assign n2392 = {n2396, 4'b1111, 2'b10, 1'b0, n2398, 32'b0, n2400};
  always @(posedge clk100)
    n2393 <= n2259;
  initial
    n2393 = 1'b0;
  always @(posedge clk100)
    n2394 <= n2263;
  initial
    n2394 = 1'b0;
  assign n2395 = n1446[101]; // extract
  always @(posedge clk100)
    n2396 <= n2282;
  initial
    n2396 = n1446[101];
  assign n2397 = n1446[93:64]; // extract
  always @(posedge clk100)
    n2398 <= n2352;
  initial
    n2398 = n1446[93:64];
  assign n2399 = n1446[31:0]; // extract
  always @(posedge clk100)
    n2400 <= n2267;
  initial
    n2400 = n1446[31:0];
  always @(posedge clk100)
    n2401 <= n2284;
  initial
    n2401 = 1'b0;
  always @(posedge clk100)
    n2402 <= n2286;
  initial
    n2402 = 1'b0;
  always @(posedge clk100)
    n2403 <= n2288;
  initial
    n2403 = 1'b0;
  always @(posedge clk100)
    n2404 <= n2290;
  always @(posedge clk100)
    n2405 <= n2292;
  always @(posedge clk100)
    n2406 <= n2294;
  always @(posedge clk100)
    n2407 <= n2297;
  initial
    n2407 = 1'b0;
  always @(posedge clk100)
    n2408 <= n2300;
  initial
    n2408 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n2409 <= n2302;
  initial
    n2409 = 26'b00000000000000000000000000;
  always @(posedge clk100)
    n2410 <= n2304;
  initial
    n2410 = 1'b0;
  always @(posedge clk100)
    n2411 <= n2307;
  initial
    n2411 = 1'b0;
  always @(posedge clk100)
    n2412 <= n2310;
  initial
    n2412 = 1'b0;
  always @(posedge clk100)
    n2413 <= n2313;
  initial
    n2413 = 8'b00000000;
  always @(posedge clk100)
    n2414 <= n2317;
  always @(posedge clk100)
    n2415 <= n2320;
  always @(posedge clk100)
    n2416 <= n2323;
  initial
    n2416 = 5'b00001;
  always @(posedge clk100)
    n2417 <= n2325;
  initial
    n2417 = 18'b000000000000000000;
  always @(posedge clk100)
    n2418 <= n2327;
  always @(posedge clk100)
    n2419 <= n2329;
  initial
    n2419 = 7'b0000000;
  always @(posedge clk100)
    n2420 <= gb_on;
  initial
    n2420 = 1'b0;
  always @(posedge clk100)
    n2421 <= n2331;
  initial
    n2421 = 8'b00000000;
  always @(posedge clk100)
    n2422 <= n2333;
  initial
    n2422 = 8'b00000000;
  always @(posedge clk100)
    n2423 <= n2335;
  initial
    n2423 = 32'b00000000000000000000000000000000;
  always @(posedge clk100)
    n2424 <= n2338;
  initial
    n2424 = 4'b0000;
  always @(posedge clk100)
    n2425 <= n2342;
  always @(posedge clk100)
    n2426 <= registerram_readen;
  always @(posedge clk100)
    n2427 <= n2345;
  initial
    n2427 = 64'b0000000000000000000000000000000000000000000000000000000000000000;
  always @(posedge clk100)
    n2428 <= n2347;
  initial
    n2428 = 1'b0;
  always @(posedge clk100)
    n2429 <= n2349;
  initial
    n2429 = 32'b00000000000000000000000000000000;
  assign n2430 = n1596[239:8]; // extract
  assign n2432 = {88'bX, n2430};
  assign n2433 = n2432[n1594 * 40 +: 40]; //(Bmux)
  assign n2434 = n2433[31:0]; // extract
  assign n2435 = n1596[239:2]; // extract
  assign n2437 = {82'bX, n2435};
  assign n2438 = n2437[n1599 * 40 +: 40]; //(Bmux)
  assign n2439 = n2438[5:0]; // extract
  assign n2440 = n1828[299:28]; // extract
  assign n2442 = {208'bX, n2440};
  assign n2443 = n2442[n1826 * 60 +: 60]; //(Bmux)
  assign n2444 = n2443[31:0]; // extract
  assign n2446 = {180'bX, 300'b000000000000000100000000000000000010000000000000000000000000000000000000000000100000000000000011000000000000000000000000000000000000000000000001000000000101000000000000000000000000000000000000000001100000000000000110000000000000000000000000000000000000000000000001000000000111000000000000000000000000};
  assign n2447 = n2446[n1832 * 60 +: 60]; //(Bmux)
  assign n2448 = n2447[27:0]; // extract
  assign n2449 = n1828[299:28]; // extract
  assign n2451 = {208'bX, n2449};
  assign n2452 = n2451[n2166 * 60 +: 60]; //(Bmux)
  assign n2453 = n2452[31:0]; // extract
  assign n2455 = {180'bX, 300'b000000000000000100000000000000000010000000000000000000000000000000000000000000100000000000000011000000000000000000000000000000000000000000000001000000000101000000000000000000000000000000000000000001100000000000000110000000000000000000000000000000000000000000000001000000000111000000000000000000000000};
  assign n2456 = n2455[n2171 * 60 +: 60]; //(Bmux)
  assign n2457 = n2456[27:0]; // extract
  initial n2404 = 0;
  initial n2405 = 0;
  initial n2406 = 0;
  initial n2414 = 0;
  initial n2415 = 0;
  initial n2418 = 0;
  initial n2425 = 0;
  initial n2426 = 0;
endmodule
