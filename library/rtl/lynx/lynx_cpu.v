// SPDX-License-Identifier: GPL-2.0-only
// AtariLynx_MiSTer fa30cfc with AX7020 changes. See ORIGIN.md and LICENSE.
module lynx_cpu
  (input  clk,
   input  ce,
   input  reset,
   output cpu_idle,
   input  dma_active,
   input  cpu_sleep,
   output bus_request,
   output bus_rnw,
   output [15:0] bus_addr,
   output [7:0] bus_datawrite,
   input  [7:0] bus_dataread,
   input  bus_done,
   input  irqrequest_in,
   input  irqclear_in,
   output irqdisabled,
   output irqpending,
   output irqfinish,
   input  load_savestate,
   input  [15:0] custom_pcaddr,
   input  custom_pcuse,
   output cpu_done,
   output [15:0] \cpu_export[pc] ,
   output [7:0] \cpu_export[rega] ,
   output [7:0] \cpu_export[regx] ,
   output [7:0] \cpu_export[regy] ,
   output [7:0] \cpu_export[regs] ,
   output [7:0] \cpu_export[regp] ,
   output \cpu_export[flagneg] ,
   output \cpu_export[flagovf] ,
   output \cpu_export[flagbrk] ,
   output \cpu_export[flagdez] ,
   output \cpu_export[flagirq] ,
   output \cpu_export[flagzer] ,
   output \cpu_export[flagcar] ,
   output \cpu_export[sleep] ,
   output \cpu_export[irqrequest] ,
   output [7:0] \cpu_export[opcodebyte_last] ,
   input  [63:0] ssbus_din,
   input  [6:0] ssbus_adr,
   input  ssbus_wren,
   input  ssbus_rst,
   output [63:0] ssbus_dout);
  wire [15:0] n1511;
  wire [7:0] n1512;
  wire [7:0] n1513;
  wire [7:0] n1514;
  wire [7:0] n1515;
  wire [7:0] n1516;
  wire n1517;
  wire n1518;
  wire n1519;
  wire n1520;
  wire n1521;
  wire n1522;
  wire n1523;
  wire n1524;
  wire n1525;
  wire [7:0] n1526;
  wire [15:0] pc;
  wire [7:0] rega;
  wire [7:0] regx;
  wire [7:0] regy;
  wire [7:0] regs;
  wire [7:0] regp;
  wire flagneg;
  wire flagovf;
  wire flagbrk;
  wire flagdez;
  wire flagirq;
  wire flagzer;
  wire flagcar;
  wire sleep;
  wire irqrequest;
  wire [4:0] addressmode;
  wire [5:0] opcode;
  wire [2:0] state;
  wire [2:0] instructionstep;
  wire [7:0] op8;
  wire [15:0] op16;
  wire [7:0] addrzp;
  wire [15:0] addrjmp;
  wire [15:0] addrlast;
  wire branchtaken;
  wire isstore;
  wire [7:0] opsecond;
  wire [7:0] opcodebyte_last;
  wire [56:0] ss_cpu;
  wire [56:0] ss_cpu_back;
  wire load_savestate_buffer;
  wire [63:0] \iss_cpu.bus_dout ;
  wire [1:0] n1546;
  wire [2:0] n1548;
  wire [3:0] n1549;
  wire [4:0] n1550;
  wire [5:0] n1551;
  wire [6:0] n1552;
  wire [7:0] n1553;
  wire n1556;
  wire n1557;
  wire n1562;
  wire n1564;
  wire n1566;
  wire n1568;
  wire n1569;
  wire n1570;
  wire n1571;
  wire n1572;
  wire n1573;
  wire n1574;
  wire n1575;
  wire n1576;
  wire n1577;
  wire n1579;
  wire n1580;
  wire n1597;
  wire [15:0] n1598;
  wire [15:0] n1600;
  wire [15:0] n1601;
  wire [7:0] n1602;
  wire [7:0] n1603;
  wire [7:0] n1604;
  wire [7:0] n1605;
  wire n1606;
  wire n1607;
  wire n1608;
  wire n1609;
  wire n1610;
  wire n1611;
  wire n1612;
  wire n1613;
  wire n1614;
  wire n1615;
  wire n1616;
  wire n1617;
  wire n1618;
  wire [15:0] n1620;
  wire n1627;
  wire n1629;
  wire [15:0] n1630;
  wire [15:0] n1631;
  wire [4:0] n1633;
  wire [5:0] n1635;
  wire [2:0] n1638;
  wire [2:0] n1640;
  wire [15:0] n1641;
  wire n1645;
  wire n1646;
  wire [15:0] n1647;
  wire [15:0] n1648;
  wire n1649;
  wire n1650;
  wire [2:0] n1651;
  wire n1652;
  wire n1653;
  wire n1657;
  wire [2:0] n1658;
  wire [2:0] n1660;
  wire [1:0] n1662;
  wire n1665;
  wire [15:0] n1667;
  wire n1669;
  wire n1671;
  wire n1673;
  wire n1675;
  wire n1677;
  wire n1679;
  wire n1681;
  wire n1683;
  wire n1685;
  wire n1687;
  wire n1689;
  wire n1691;
  wire n1693;
  wire n1695;
  wire n1697;
  wire n1699;
  wire n1701;
  wire n1703;
  wire n1705;
  wire n1707;
  wire n1709;
  wire n1711;
  wire n1713;
  wire n1715;
  wire n1717;
  wire [7:0] n1719;
  wire n1721;
  wire [7:0] n1723;
  wire n1725;
  wire n1727;
  wire n1729;
  wire n1731;
  wire [4:0] n1732;
  wire n1734;
  wire [1:0] n1735;
  wire n1736;
  wire n1737;
  wire n1740;
  wire n1742;
  wire n1743;
  wire n1744;
  wire n1747;
  wire n1749;
  wire n1750;
  wire n1751;
  wire n1754;
  wire n1756;
  wire n1757;
  wire n1758;
  wire n1761;
  wire n1763;
  wire [3:0] n1764;
  reg n1766;
  wire [3:0] n1767;
  wire n1769;
  wire [3:0] n1770;
  wire n1772;
  wire n1774;
  wire n1776;
  wire n1778;
  wire n1780;
  wire n1782;
  wire n1784;
  wire n1786;
  wire [7:0] n1788;
  wire n1790;
  wire n1792;
  wire n1794;
  wire n1796;
  wire [7:0] n1798;
  wire n1800;
  wire n1802;
  wire [7:0] n1804;
  wire n1806;
  wire n1808;
  wire [15:0] n1809;
  reg n1811;
  reg n1814;
  reg n1817;
  reg n1820;
  reg [4:0] n1826;
  reg [5:0] n1844;
  reg [2:0] n1850;
  reg [7:0] n1851;
  wire [3:0] n1852;
  wire n1854;
  wire n1855;
  wire n1856;
  wire [3:0] n1857;
  wire n1859;
  wire n1861;
  wire n1863;
  wire n1865;
  wire [7:0] n1867;
  wire n1869;
  wire n1871;
  wire n1873;
  wire n1875;
  wire [7:0] n1876;
  reg [5:0] n1886;
  reg [7:0] n1887;
  wire n1889;
  wire n1891;
  wire n1893;
  wire n1895;
  wire n1897;
  wire n1899;
  wire n1901;
  wire n1903;
  wire [7:0] n1904;
  reg [4:0] n1914;
  reg [2:0] n1922;
  wire n1924;
  wire n1926;
  wire n1928;
  wire n1930;
  wire n1932;
  wire n1934;
  wire n1936;
  wire n1938;
  wire [7:0] n1939;
  reg [4:0] n1942;
  reg [5:0] n1952;
  reg [2:0] n1955;
  reg [7:0] n1957;
  reg n1961;
  reg [7:0] n1963;
  wire n1965;
  wire n1967;
  wire n1969;
  wire n1971;
  wire n1973;
  wire n1975;
  wire n1977;
  wire n1979;
  wire n1981;
  wire [7:0] n1982;
  reg [4:0] n1992;
  reg [2:0] n2002;
  wire n2004;
  wire n2006;
  wire n2008;
  wire n2010;
  wire n2012;
  wire n2014;
  wire n2016;
  wire n2018;
  wire [7:0] n2019;
  reg [5:0] n2029;
  reg [7:0] n2031;
  reg n2035;
  reg [7:0] n2037;
  wire n2039;
  wire n2041;
  wire n2043;
  wire n2045;
  wire n2047;
  wire n2049;
  wire n2051;
  wire n2053;
  wire n2055;
  wire [7:0] n2056;
  reg [4:0] n2066;
  reg [2:0] n2074;
  reg [7:0] n2076;
  wire n2078;
  wire n2080;
  wire n2082;
  wire n2084;
  wire [31:0] n2085;
  wire n2087;
  wire [4:0] n2089;
  wire n2091;
  wire [31:0] n2092;
  wire n2094;
  wire [4:0] n2096;
  wire [31:0] n2097;
  wire n2099;
  wire [4:0] n2101;
  wire n2103;
  wire n2105;
  wire n2107;
  wire [7:0] n2108;
  reg [4:0] n2110;
  reg [5:0] n2120;
  reg [7:0] n2122;
  reg n2126;
  wire n2128;
  wire n2164;
  wire [3:0] n2165;
  reg [4:0] n2168;
  reg [5:0] n2171;
  reg [2:0] n2174;
  reg [7:0] n2176;
  reg n2179;
  reg [7:0] n2181;
  wire [4:0] n2183;
  wire [5:0] n2184;
  wire [2:0] n2186;
  wire [7:0] n2187;
  wire n2189;
  wire [7:0] n2190;
  wire n2191;
  wire n2192;
  wire n2193;
  wire n2194;
  wire [4:0] n2195;
  wire [5:0] n2196;
  wire [2:0] n2197;
  wire [7:0] n2198;
  wire n2200;
  wire [7:0] n2201;
  wire n2202;
  wire n2203;
  wire n2204;
  wire n2205;
  wire [4:0] n2207;
  wire [5:0] n2209;
  wire [2:0] n2211;
  wire [7:0] n2212;
  wire n2214;
  wire n2216;
  wire [7:0] n2217;
  wire n2218;
  wire n2219;
  wire n2220;
  wire n2221;
  wire [4:0] n2223;
  wire [5:0] n2225;
  wire [2:0] n2227;
  wire [7:0] n2228;
  wire n2230;
  wire n2232;
  wire [7:0] n2233;
  wire n2234;
  wire n2235;
  wire n2236;
  wire n2237;
  wire [4:0] n2239;
  wire [5:0] n2241;
  wire [2:0] n2243;
  wire [7:0] n2244;
  wire n2246;
  wire n2248;
  wire [7:0] n2249;
  wire n2250;
  wire n2251;
  wire n2252;
  wire n2253;
  wire [4:0] n2255;
  wire [5:0] n2257;
  wire [2:0] n2259;
  wire [7:0] n2260;
  wire n2262;
  wire n2264;
  wire [7:0] n2265;
  wire n2266;
  wire n2267;
  wire n2268;
  wire n2269;
  wire [4:0] n2271;
  wire [5:0] n2273;
  wire [2:0] n2275;
  wire [7:0] n2276;
  wire n2278;
  wire n2280;
  wire [7:0] n2281;
  wire n2282;
  wire n2283;
  wire n2284;
  wire n2285;
  wire [4:0] n2287;
  wire [5:0] n2289;
  wire [2:0] n2291;
  wire [7:0] n2292;
  wire n2294;
  wire n2296;
  wire [7:0] n2297;
  wire n2298;
  wire n2299;
  wire n2300;
  wire n2301;
  wire [4:0] n2303;
  wire [5:0] n2305;
  wire [2:0] n2307;
  wire [7:0] n2308;
  wire n2310;
  wire n2312;
  wire [7:0] n2313;
  wire n2314;
  wire n2315;
  wire n2316;
  wire n2317;
  wire [4:0] n2319;
  wire [5:0] n2321;
  wire [2:0] n2323;
  wire [7:0] n2324;
  wire n2326;
  wire n2328;
  wire [7:0] n2329;
  wire n2330;
  wire n2331;
  wire n2332;
  wire n2333;
  wire [4:0] n2335;
  wire [5:0] n2337;
  wire [2:0] n2339;
  wire [7:0] n2341;
  wire n2343;
  wire n2345;
  wire [7:0] n2346;
  wire n2347;
  wire n2348;
  wire n2349;
  wire n2350;
  wire [4:0] n2352;
  wire [5:0] n2354;
  wire [2:0] n2356;
  wire [7:0] n2358;
  wire n2360;
  wire n2362;
  wire [7:0] n2363;
  wire n2364;
  wire n2365;
  wire n2366;
  wire n2367;
  wire [4:0] n2369;
  wire [5:0] n2371;
  wire [2:0] n2373;
  wire [7:0] n2375;
  wire n2377;
  wire n2379;
  wire [7:0] n2380;
  wire n2381;
  wire n2382;
  wire n2383;
  wire n2384;
  wire [4:0] n2386;
  wire [5:0] n2388;
  wire [2:0] n2390;
  wire [7:0] n2392;
  wire n2394;
  wire n2396;
  wire [7:0] n2397;
  wire n2398;
  wire n2399;
  wire n2400;
  wire n2401;
  wire [4:0] n2403;
  wire [5:0] n2405;
  wire [2:0] n2407;
  wire [7:0] n2408;
  wire n2410;
  wire n2412;
  wire [7:0] n2413;
  wire n2414;
  wire n2415;
  wire n2416;
  wire n2417;
  wire [4:0] n2419;
  wire [5:0] n2421;
  wire [2:0] n2423;
  wire [7:0] n2424;
  wire n2426;
  wire n2428;
  wire [7:0] n2429;
  wire n2430;
  wire n2431;
  wire n2432;
  wire n2433;
  wire [4:0] n2435;
  wire [5:0] n2437;
  wire [2:0] n2439;
  wire [7:0] n2440;
  wire n2442;
  wire n2444;
  wire [7:0] n2445;
  wire n2446;
  wire n2447;
  wire n2448;
  wire n2449;
  wire [4:0] n2451;
  wire [5:0] n2453;
  wire [2:0] n2455;
  wire [7:0] n2456;
  wire n2458;
  wire n2460;
  wire [7:0] n2461;
  wire n2462;
  wire n2463;
  wire n2464;
  wire n2465;
  wire [4:0] n2467;
  wire [5:0] n2469;
  wire [2:0] n2471;
  wire [7:0] n2472;
  wire n2474;
  wire n2476;
  wire [7:0] n2477;
  wire n2478;
  wire n2479;
  wire n2480;
  wire n2481;
  wire [4:0] n2483;
  wire [5:0] n2485;
  wire [2:0] n2487;
  wire [7:0] n2488;
  wire n2490;
  wire n2492;
  wire [7:0] n2493;
  wire n2494;
  wire n2495;
  wire n2496;
  wire n2497;
  wire [4:0] n2499;
  wire [5:0] n2501;
  wire [2:0] n2503;
  wire [7:0] n2504;
  wire n2506;
  wire n2508;
  wire [7:0] n2509;
  wire n2510;
  wire n2511;
  wire n2512;
  wire n2513;
  wire [4:0] n2515;
  wire [5:0] n2517;
  wire [2:0] n2519;
  wire [7:0] n2520;
  wire n2522;
  wire n2524;
  wire [7:0] n2525;
  wire n2526;
  wire n2527;
  wire n2528;
  wire n2529;
  wire [4:0] n2531;
  wire [5:0] n2533;
  wire [2:0] n2535;
  wire [7:0] n2536;
  wire n2538;
  wire n2540;
  wire [7:0] n2541;
  wire n2542;
  wire n2543;
  wire n2544;
  wire n2545;
  wire [4:0] n2547;
  wire [5:0] n2549;
  wire [2:0] n2551;
  wire [7:0] n2552;
  wire n2554;
  wire n2556;
  wire [7:0] n2557;
  wire n2558;
  wire n2559;
  wire n2560;
  wire n2561;
  wire [4:0] n2563;
  wire [5:0] n2565;
  wire [2:0] n2567;
  wire [7:0] n2568;
  wire n2570;
  wire n2572;
  wire [7:0] n2573;
  wire n2574;
  wire n2575;
  wire n2576;
  wire n2577;
  wire [4:0] n2579;
  wire [5:0] n2581;
  wire [2:0] n2583;
  wire [7:0] n2584;
  wire n2586;
  wire n2588;
  wire [7:0] n2589;
  wire n2590;
  wire n2591;
  wire n2592;
  wire n2593;
  wire [4:0] n2595;
  wire [5:0] n2597;
  wire [2:0] n2599;
  wire [7:0] n2600;
  wire n2602;
  wire n2604;
  wire [7:0] n2605;
  wire n2606;
  wire n2607;
  wire n2608;
  wire n2609;
  wire [4:0] n2611;
  wire [5:0] n2613;
  wire [2:0] n2615;
  wire [7:0] n2616;
  wire n2618;
  wire n2620;
  wire [7:0] n2621;
  wire n2622;
  wire n2623;
  wire n2624;
  wire n2625;
  wire [4:0] n2627;
  wire [5:0] n2629;
  wire [2:0] n2631;
  wire [7:0] n2632;
  wire n2634;
  wire n2636;
  wire [7:0] n2637;
  wire n2638;
  wire n2639;
  wire n2640;
  wire n2641;
  wire [4:0] n2643;
  wire [5:0] n2645;
  wire [2:0] n2647;
  wire [7:0] n2648;
  wire n2650;
  wire n2652;
  wire [7:0] n2653;
  wire n2654;
  wire n2655;
  wire n2656;
  wire n2657;
  wire [4:0] n2659;
  wire [5:0] n2661;
  wire [2:0] n2663;
  wire [7:0] n2664;
  wire n2666;
  wire n2668;
  wire [7:0] n2669;
  wire n2670;
  wire n2671;
  wire n2672;
  wire n2673;
  wire [4:0] n2675;
  wire [5:0] n2677;
  wire [2:0] n2679;
  wire [7:0] n2680;
  wire n2682;
  wire n2684;
  wire [7:0] n2685;
  wire n2686;
  wire n2687;
  wire n2688;
  wire n2689;
  wire [4:0] n2691;
  wire [5:0] n2693;
  wire [2:0] n2695;
  wire [7:0] n2696;
  wire n2698;
  wire n2700;
  wire [7:0] n2701;
  wire n2702;
  wire n2703;
  wire n2704;
  wire n2705;
  wire [4:0] n2707;
  wire [5:0] n2710;
  wire [2:0] n2713;
  wire [7:0] n2715;
  wire [15:0] n2717;
  wire n2720;
  wire n2723;
  wire [7:0] n2725;
  wire n2726;
  wire n2727;
  wire n2728;
  wire n2729;
  wire [4:0] n2730;
  wire [5:0] n2731;
  wire [2:0] n2733;
  wire [2:0] n2734;
  wire [7:0] n2735;
  wire [15:0] n2736;
  wire n2737;
  wire n2738;
  wire [7:0] n2739;
  wire [7:0] n2740;
  wire n2746;
  wire [31:0] n2747;
  wire n2749;
  wire [31:0] n2750;
  wire n2752;
  wire [15:0] n2754;
  wire [15:0] n2755;
  wire n2757;
  wire [31:0] n2758;
  wire n2760;
  wire [15:0] n2762;
  wire [15:0] n2763;
  wire [31:0] n2764;
  wire n2766;
  wire [15:0] n2768;
  wire [15:0] n2769;
  wire [31:0] n2770;
  wire n2772;
  wire n2774;
  wire [15:0] n2775;
  wire [15:0] n2776;
  wire [15:0] n2777;
  wire [15:0] n2778;
  wire [15:0] n2779;
  wire [15:0] n2780;
  wire n2782;
  wire [15:0] n2783;
  wire [15:0] n2784;
  wire [15:0] n2785;
  wire [15:0] n2786;
  wire [15:0] n2787;
  wire [15:0] n2788;
  wire n2791;
  wire [5:0] n2793;
  wire [2:0] n2796;
  wire n2798;
  wire [15:0] n2799;
  wire n2800;
  wire [2:0] n2802;
  wire [15:0] n2803;
  wire n2805;
  wire n2807;
  wire n2808;
  wire n2810;
  wire n2811;
  wire [31:0] n2812;
  wire n2814;
  wire [15:0] n2816;
  wire [15:0] n2817;
  wire [31:0] n2818;
  wire n2820;
  wire [15:0] n2822;
  wire [15:0] n2823;
  wire [31:0] n2824;
  wire n2826;
  wire [15:0] n2827;
  wire [31:0] n2828;
  wire n2830;
  wire [15:0] n2832;
  wire [15:0] n2833;
  wire n2835;
  wire n2837;
  wire n2838;
  wire [7:0] n2840;
  wire [7:0] n2842;
  wire [15:0] n2843;
  wire [15:0] n2845;
  wire n2847;
  wire [31:0] n2848;
  wire n2850;
  wire [7:0] n2852;
  wire [7:0] n2854;
  wire [15:0] n2855;
  wire [15:0] n2857;
  wire [15:0] n2858;
  wire [7:0] n2859;
  wire [31:0] n2860;
  wire n2862;
  wire [7:0] n2864;
  wire [7:0] n2866;
  wire [15:0] n2867;
  wire [15:0] n2869;
  wire [15:0] n2870;
  wire [7:0] n2871;
  wire n2873;
  wire [15:0] n2874;
  wire [15:0] n2876;
  wire [7:0] n2878;
  wire n2880;
  wire [15:0] n2881;
  wire [15:0] n2883;
  wire [7:0] n2885;
  wire [31:0] n2886;
  wire n2888;
  wire [7:0] n2889;
  wire [7:0] n2890;
  wire [31:0] n2891;
  wire n2893;
  wire [7:0] n2894;
  wire [7:0] n2895;
  wire n2897;
  wire [31:0] n2898;
  wire n2900;
  wire [15:0] n2902;
  wire [15:0] n2903;
  wire [31:0] n2904;
  wire n2906;
  wire [15:0] n2907;
  wire [15:0] n2908;
  wire n2910;
  wire [7:0] n2911;
  wire [15:0] n2912;
  wire [7:0] n2913;
  wire [15:0] n2914;
  wire [15:0] n2915;
  wire [15:0] n2916;
  wire n2918;
  wire [7:0] n2919;
  wire [15:0] n2920;
  wire [7:0] n2921;
  wire [15:0] n2922;
  wire [15:0] n2923;
  wire [15:0] n2924;
  wire n2927;
  wire [5:0] n2929;
  wire [2:0] n2932;
  wire n2934;
  wire [15:0] n2935;
  wire n2936;
  wire [2:0] n2938;
  wire [15:0] n2939;
  wire n2941;
  wire n2943;
  wire n2944;
  wire n2946;
  wire n2947;
  wire [31:0] n2948;
  wire n2950;
  wire [15:0] n2952;
  wire [15:0] n2953;
  wire [31:0] n2954;
  wire n2956;
  wire [15:0] n2957;
  wire [15:0] n2958;
  wire [31:0] n2959;
  wire n2961;
  wire [15:0] n2962;
  wire [15:0] n2964;
  wire [15:0] n2965;
  wire [31:0] n2966;
  wire n2968;
  wire n2971;
  wire [5:0] n2973;
  wire [2:0] n2976;
  wire n2978;
  wire [15:0] n2979;
  wire n2980;
  wire [2:0] n2982;
  wire [15:0] n2983;
  wire n2985;
  wire n2987;
  wire n2988;
  wire [31:0] n2989;
  wire n2991;
  wire [15:0] n2993;
  wire [15:0] n2994;
  wire [31:0] n2995;
  wire n2997;
  wire [15:0] n2998;
  wire [15:0] n2999;
  wire [31:0] n3000;
  wire n3002;
  wire [15:0] n3003;
  wire [15:0] n3005;
  wire [15:0] n3006;
  wire [31:0] n3007;
  wire n3009;
  wire [15:0] n3010;
  wire [15:0] n3011;
  wire [15:0] n3012;
  wire [15:0] n3013;
  wire n3016;
  wire [5:0] n3018;
  wire [2:0] n3021;
  wire n3023;
  wire [15:0] n3024;
  wire n3025;
  wire [2:0] n3027;
  wire [15:0] n3028;
  wire n3030;
  wire n3032;
  wire n3034;
  wire n3035;
  wire [10:0] n3036;
  reg n3041;
  reg [15:0] n3044;
  reg [7:0] n3046;
  reg [15:0] n3048;
  reg [7:0] n3050;
  reg [5:0] n3052;
  reg [2:0] n3057;
  reg [15:0] n3060;
  wire n3062;
  wire n3064;
  wire n3066;
  wire n3068;
  wire n3069;
  wire n3070;
  wire n3071;
  wire n3072;
  wire n3073;
  wire n3074;
  wire n3075;
  wire n3077;
  wire [7:0] n3078;
  wire n3080;
  wire [7:0] n3081;
  wire n3083;
  wire [7:0] n3084;
  wire n3086;
  wire n3087;
  wire [6:0] n3088;
  wire [7:0] n3090;
  wire n3092;
  wire [7:0] n3093;
  wire n3096;
  wire n3098;
  wire n3099;
  wire [6:0] n3100;
  wire [7:0] n3101;
  wire n3103;
  wire [7:0] n3104;
  wire n3107;
  wire n3109;
  wire n3110;
  wire [6:0] n3111;
  wire [7:0] n3113;
  wire n3115;
  wire [7:0] n3116;
  wire n3119;
  wire n3121;
  wire n3122;
  wire [6:0] n3123;
  wire [7:0] n3124;
  wire n3126;
  wire [7:0] n3127;
  wire n3130;
  wire n3132;
  wire [7:0] n3134;
  wire n3136;
  wire [7:0] n3138;
  wire n3140;
  wire [7:0] n3141;
  wire n3143;
  wire n3146;
  wire [7:0] n3147;
  wire n3149;
  wire [7:0] n3150;
  wire n3152;
  wire n3155;
  wire [7:0] n3156;
  wire [7:0] n3157;
  wire n3159;
  wire [3:0] n3160;
  wire [4:0] n3161;
  wire [3:0] n3162;
  wire [4:0] n3163;
  wire [4:0] n3164;
  wire [4:0] n3166;
  wire [4:0] n3167;
  wire [3:0] n3168;
  wire [4:0] n3169;
  wire [3:0] n3170;
  wire [4:0] n3171;
  wire [4:0] n3172;
  wire n3174;
  wire [4:0] n3176;
  wire [4:0] n3178;
  wire [4:0] n3179;
  wire [4:0] n3180;
  wire n3181;
  wire n3182;
  wire n3183;
  wire n3184;
  wire n3185;
  wire n3186;
  wire n3187;
  wire n3188;
  wire n3191;
  wire n3193;
  wire [4:0] n3195;
  wire [4:0] n3196;
  wire n3197;
  wire [3:0] n3198;
  wire [3:0] n3199;
  wire [7:0] n3200;
  wire [8:0] n3201;
  wire [8:0] n3202;
  wire [8:0] n3203;
  wire [8:0] n3205;
  wire [8:0] n3206;
  wire n3207;
  wire n3208;
  wire n3209;
  wire n3210;
  wire n3211;
  wire n3212;
  wire n3213;
  wire n3214;
  wire n3217;
  wire n3218;
  wire [7:0] n3219;
  wire [7:0] n3220;
  wire [7:0] n3221;
  wire n3222;
  wire n3223;
  wire [7:0] n3224;
  wire n3229;
  wire [8:0] n3230;
  wire [8:0] n3231;
  wire [8:0] n3232;
  wire n3233;
  wire [8:0] n3235;
  wire [8:0] n3236;
  wire [3:0] n3237;
  wire [4:0] n3238;
  wire [3:0] n3239;
  wire [4:0] n3240;
  wire [4:0] n3241;
  wire n3242;
  wire [4:0] n3244;
  wire [4:0] n3245;
  wire [3:0] n3246;
  wire [4:0] n3247;
  wire [3:0] n3248;
  wire [4:0] n3249;
  wire [4:0] n3250;
  wire n3251;
  wire n3252;
  wire n3253;
  wire n3254;
  wire n3255;
  wire n3256;
  wire n3257;
  wire n3260;
  wire n3261;
  wire [4:0] n3263;
  wire [4:0] n3264;
  wire n3265;
  wire [4:0] n3267;
  wire [4:0] n3268;
  wire n3269;
  wire [4:0] n3271;
  wire [4:0] n3272;
  wire n3273;
  wire n3274;
  wire [3:0] n3275;
  wire [3:0] n3276;
  wire [7:0] n3277;
  wire [8:0] n3278;
  wire [8:0] n3279;
  wire [8:0] n3280;
  wire n3281;
  wire [8:0] n3283;
  wire [8:0] n3284;
  wire n3285;
  wire n3286;
  wire n3287;
  wire n3288;
  wire n3289;
  wire n3290;
  wire n3291;
  wire n3294;
  wire n3295;
  wire n3296;
  wire [7:0] n3297;
  wire [7:0] n3298;
  wire [7:0] n3299;
  wire n3300;
  wire n3301;
  wire [7:0] n3302;
  wire n3307;
  wire n3309;
  wire n3310;
  wire n3311;
  wire n3312;
  wire n3313;
  wire [7:0] n3314;
  wire n3316;
  wire n3319;
  wire n3321;
  wire n3322;
  wire n3325;
  wire [7:0] n3326;
  wire n3328;
  wire [15:0] n3329;
  wire [15:0] n3330;
  wire [15:0] n3331;
  wire n3333;
  wire n3335;
  wire [15:0] n3337;
  wire n3339;
  wire n3340;
  wire n3341;
  wire n3342;
  wire n3343;
  wire n3344;
  wire n3345;
  wire n3346;
  wire n3347;
  wire n3348;
  wire n3351;
  wire n3353;
  wire [15:0] n3355;
  wire n3357;
  wire [7:0] n3359;
  wire n3361;
  wire n3363;
  wire [7:0] n3365;
  wire n3367;
  wire n3369;
  wire [28:0] n3370;
  reg n3372;
  reg n3379;
  reg [15:0] n3382;
  reg [7:0] n3383;
  reg [7:0] n3384;
  reg [7:0] n3385;
  reg [7:0] n3386;
  reg n3387;
  reg n3388;
  reg n3389;
  reg n3392;
  reg n3395;
  reg n3396;
  reg n3397;
  reg [4:0] n3403;
  reg [5:0] n3409;
  reg [2:0] n3416;
  reg [2:0] n3423;
  reg [7:0] n3424;
  reg [15:0] n3425;
  reg n3431;
  reg n3449;
  reg [7:0] n3451;
  wire n3456;
  wire n3459;
  wire n3460;
  wire n3461;
  wire n3462;
  wire n3465;
  wire n3467;
  wire [15:0] n3468;
  wire [7:0] n3469;
  wire n3471;
  wire [5:0] n3473;
  wire [2:0] n3475;
  wire n3477;
  wire n3478;
  wire [15:0] n3479;
  wire [7:0] n3480;
  wire n3482;
  wire n3484;
  wire [15:0] n3485;
  wire [7:0] n3486;
  wire [7:0] n3487;
  wire [7:0] n3488;
  wire [7:0] n3489;
  wire n3490;
  wire n3491;
  wire n3492;
  wire n3493;
  wire n3494;
  wire n3495;
  wire n3496;
  wire [4:0] n3497;
  wire [5:0] n3498;
  wire [2:0] n3499;
  wire [2:0] n3500;
  wire [7:0] n3501;
  wire [15:0] n3502;
  wire [15:0] n3503;
  wire n3511;
  wire [31:0] n3512;
  wire n3514;
  wire [31:0] n3515;
  wire [31:0] n3517;
  wire [2:0] n3518;
  wire [2:0] n3519;
  wire [2:0] n3521;
  wire n3522;
  wire n3524;
  wire [31:0] n3525;
  wire n3527;
  wire [31:0] n3528;
  wire [31:0] n3530;
  wire [2:0] n3531;
  wire [2:0] n3532;
  wire [31:0] n3533;
  wire n3535;
  wire [7:0] n3536;
  wire n3538;
  wire [31:0] n3539;
  wire n3541;
  wire [7:0] n3542;
  wire [7:0] n3543;
  wire [31:0] n3544;
  wire n3546;
  wire n3548;
  wire n3550;
  wire n3551;
  wire [2:0] n3553;
  wire n3554;
  wire [7:0] n3555;
  wire [7:0] n3556;
  wire [31:0] n3557;
  wire n3559;
  wire [7:0] n3560;
  wire n3562;
  wire n3564;
  wire n3565;
  wire n3567;
  wire n3568;
  wire [31:0] n3569;
  wire n3571;
  wire [7:0] n3572;
  wire [7:0] n3573;
  wire [31:0] n3574;
  wire n3576;
  wire [7:0] n3577;
  wire [7:0] n3578;
  wire [31:0] n3579;
  wire n3581;
  wire [7:0] n3582;
  wire [7:0] n3583;
  wire [31:0] n3584;
  wire n3586;
  wire [7:0] n3587;
  wire [7:0] n3588;
  wire n3590;
  wire [31:0] n3591;
  wire n3593;
  wire [7:0] n3594;
  wire [7:0] n3595;
  wire [31:0] n3596;
  wire n3598;
  wire [7:0] n3599;
  wire [15:0] n3600;
  wire [15:0] n3601;
  wire [15:0] n3602;
  wire [7:0] n3603;
  wire [15:0] n3604;
  wire [15:0] n3605;
  wire [31:0] n3606;
  wire n3608;
  wire [7:0] n3609;
  wire [7:0] n3610;
  wire [31:0] n3611;
  wire n3613;
  wire [7:0] n3614;
  wire [7:0] n3615;
  wire n3617;
  wire n3619;
  wire [31:0] n3620;
  wire n3622;
  wire [7:0] n3623;
  wire [7:0] n3624;
  wire [31:0] n3625;
  wire n3627;
  wire [7:0] n3628;
  wire [7:0] n3629;
  wire n3631;
  wire [31:0] n3632;
  wire n3634;
  wire [7:0] n3635;
  wire [31:0] n3636;
  wire n3638;
  wire [7:0] n3639;
  wire n3641;
  wire n3643;
  wire n3644;
  wire n3646;
  wire n3647;
  wire [31:0] n3648;
  wire n3650;
  wire [7:0] n3651;
  wire [7:0] n3652;
  wire [31:0] n3653;
  wire n3655;
  wire [7:0] n3656;
  wire [7:0] n3657;
  wire [31:0] n3658;
  wire n3660;
  wire [7:0] n3661;
  wire [7:0] n3662;
  wire [31:0] n3663;
  wire n3665;
  wire [7:0] n3666;
  wire n3668;
  wire [31:0] n3669;
  wire n3671;
  wire [7:0] n3672;
  wire [31:0] n3673;
  wire n3675;
  wire [7:0] n3676;
  wire [7:0] n3677;
  wire [31:0] n3678;
  wire n3680;
  wire [7:0] n3681;
  wire [7:0] n3682;
  wire [31:0] n3683;
  wire n3685;
  wire [7:0] n3686;
  wire n3688;
  wire n3690;
  wire n3691;
  wire [8:0] n3692;
  reg [2:0] n3693;
  reg [7:0] n3694;
  wire [7:0] n3695;
  reg [7:0] n3696;
  wire [7:0] n3697;
  reg [7:0] n3698;
  reg [7:0] n3699;
  wire [7:0] n3700;
  wire [7:0] n3701;
  reg [7:0] n3702;
  wire [7:0] n3703;
  wire [7:0] n3704;
  reg [7:0] n3705;
  wire [2:0] n3707;
  wire [2:0] n3708;
  wire [7:0] n3709;
  wire [15:0] n3710;
  wire [15:0] n3711;
  wire [7:0] n3712;
  wire [15:0] n3713;
  wire [15:0] n3714;
  wire n3716;
  wire [4:0] n3717;
  reg n3720;
  reg n3723;
  reg [15:0] n3725;
  reg [7:0] n3727;
  reg n3730;
  reg n3734;
  reg [15:0] n3736;
  reg [7:0] n3738;
  reg [7:0] n3740;
  reg [7:0] n3742;
  reg [7:0] n3744;
  reg n3746;
  reg n3748;
  reg n3750;
  reg n3752;
  reg n3754;
  reg n3756;
  reg n3758;
  reg [4:0] n3760;
  reg [5:0] n3762;
  reg [2:0] n3764;
  reg [2:0] n3766;
  reg [7:0] n3768;
  reg [15:0] n3770;
  reg [7:0] n3772;
  reg [15:0] n3774;
  reg [15:0] n3776;
  reg n3778;
  reg n3780;
  reg [7:0] n3782;
  reg [7:0] n3784;
  wire n3809;
  wire n3810;
  wire [15:0] n3811;
  wire [7:0] n3812;
  wire n3813;
  wire n3815;
  wire [15:0] n3816;
  wire [7:0] n3817;
  wire [7:0] n3818;
  wire [7:0] n3819;
  wire [7:0] n3820;
  wire n3821;
  wire n3822;
  wire n3823;
  wire n3824;
  wire n3825;
  wire n3826;
  wire n3827;
  wire [4:0] n3828;
  wire [5:0] n3829;
  wire [2:0] n3830;
  wire [2:0] n3831;
  wire [7:0] n3832;
  wire [15:0] n3833;
  wire [7:0] n3834;
  wire [15:0] n3835;
  wire [15:0] n3836;
  wire n3837;
  wire n3838;
  wire [7:0] n3839;
  wire [7:0] n3840;
  wire n3854;
  wire n3855;
  wire [15:0] n3856;
  wire [7:0] n3857;
  wire n3859;
  wire n3861;
  wire [15:0] n3863;
  wire [7:0] n3864;
  wire [7:0] n3865;
  wire [7:0] n3866;
  wire [7:0] n3867;
  wire n3868;
  wire n3869;
  wire n3870;
  wire n3871;
  wire n3872;
  wire n3873;
  wire n3874;
  wire [4:0] n3877;
  wire [5:0] n3878;
  wire [2:0] n3880;
  wire [2:0] n3881;
  wire [7:0] n3882;
  wire [15:0] n3883;
  wire [7:0] n3884;
  wire [15:0] n3885;
  wire [15:0] n3886;
  wire n3887;
  wire n3888;
  wire [7:0] n3889;
  wire [7:0] n3891;
  wire n3893;
  wire n3954;
  wire [56:0] n3957;
  wire [72:0] n3958;
  reg n3959;
  reg n3960;
  reg [15:0] n3961;
  reg [7:0] n3962;
  reg n3963;
  reg n3964;
  reg [15:0] n3965;
  reg [7:0] n3966;
  reg [7:0] n3967;
  reg [7:0] n3968;
  reg [7:0] n3969;
  reg n3970;
  reg n3971;
  reg n3972;
  reg n3973;
  reg n3974;
  reg n3975;
  reg n3976;
  wire n3977;
  reg n3978;
  reg n3979;
  reg [4:0] n3980;
  reg [5:0] n3981;
  reg [2:0] n3982;
  reg [2:0] n3983;
  reg [7:0] n3984;
  reg [15:0] n3985;
  reg [7:0] n3986;
  reg [15:0] n3987;
  reg [15:0] n3988;
  reg n3989;
  reg n3990;
  reg [7:0] n3991;
  reg [7:0] n3992;
  reg n3993;
  assign cpu_idle = n1557; //(module output)
  assign bus_request = n3959; //(module output)
  assign bus_rnw = n3960; //(module output)
  assign bus_addr = n3961; //(module output)
  assign bus_datawrite = n3962; //(module output)
  assign irqdisabled = flagirq; //(module output)
  assign irqpending = irqrequest; //(module output)
  assign irqfinish = n3963; //(module output)
  assign cpu_done = n3964; //(module output)
  assign \cpu_export[pc]  = n1511; //(module output)
  assign \cpu_export[rega]  = n1512; //(module output)
  assign \cpu_export[regx]  = n1513; //(module output)
  assign \cpu_export[regy]  = n1514; //(module output)
  assign \cpu_export[regs]  = n1515; //(module output)
  assign \cpu_export[regp]  = n1516; //(module output)
  assign \cpu_export[flagneg]  = n1517; //(module output)
  assign \cpu_export[flagovf]  = n1518; //(module output)
  assign \cpu_export[flagbrk]  = n1519; //(module output)
  assign \cpu_export[flagdez]  = n1520; //(module output)
  assign \cpu_export[flagirq]  = n1521; //(module output)
  assign \cpu_export[flagzer]  = n1522; //(module output)
  assign \cpu_export[flagcar]  = n1523; //(module output)
  assign \cpu_export[sleep]  = n1524; //(module output)
  assign \cpu_export[irqrequest]  = n1525; //(module output)
  assign \cpu_export[opcodebyte_last]  = n1526; //(module output)
  assign ssbus_dout = \iss_cpu.bus_dout ; //(module output)
  // cpu:9
  assign n1511 = n3958[15:0];
  // cpu:9
  assign n1512 = n3958[23:16];
  // cpu:9
  assign n1513 = n3958[31:24];
  // cpu:9
  assign n1514 = n3958[39:32];
  // cpu:9
  assign n1515 = n3958[47:40];
  // cpu:9
  assign n1516 = n3958[55:48];
  // cpu:9
  assign n1517 = n3958[56];
  // cpu:9
  assign n1518 = n3958[57];
  // cpu:9
  assign n1519 = n3958[58];
  // cpu:9
  assign n1520 = n3958[59];
  // cpu:9
  assign n1521 = n3958[60];
  // cpu:9
  assign n1522 = n3958[61];
  // cpu:9
  assign n1523 = n3958[62];
  // cpu:9
  assign n1524 = n3958[63];
  // cpu:9
  assign n1525 = n3958[64];
  // cpu:9
  assign n1526 = n3958[72:65];
  // cpu:129
  assign pc = n3965;
  // cpu:130
  assign rega = n3966;
  // cpu:131
  assign regx = n3967;
  // cpu:132
  assign regy = n3968;
  // cpu:133
  assign regs = n3969;
  // cpu:134
  assign regp = n1553;
  // cpu:135
  assign flagneg = n3970;
  // cpu:136
  assign flagovf = n3971;
  // cpu:137
  assign flagbrk = n3972;
  // cpu:138
  assign flagdez = n3973;
  // cpu:139
  assign flagirq = n3974;
  // cpu:140
  assign flagzer = n3975;
  // cpu:141
  assign flagcar = n3976;
  // cpu:143
  assign sleep = n3978;
  // cpu:144
  assign irqrequest = n3979;
  // cpu:147
  assign addressmode = n3980;
  // cpu:148
  assign opcode = n3981;
  // cpu:149
  assign state = n3982;
  // cpu:150
  assign instructionstep = n3983;
  // cpu:151
  assign op8 = n3984;
  // cpu:152
  assign op16 = n3985;
  // cpu:153
  assign addrzp = n3986;
  // cpu:155
  assign addrjmp = n3987;
  // cpu:156
  assign addrlast = n3988;
  // cpu:157
  assign branchtaken = n3989;
  // cpu:158
  assign isstore = n3990;
  // cpu:159
  assign opsecond = n3991;
  // cpu:160
  assign opcodebyte_last = n3992;
  // cpu:165
  assign ss_cpu_back = n3957;
  // cpu:167
  assign load_savestate_buffer = n3993;
  // cpu:175
  lynx_ereg_ss_0_712fafa524 iss_cpu (
    .clk(clk),
    .bus_din(ssbus_din),
    .bus_adr(ssbus_adr),
    .bus_wren(ssbus_wren),
    .bus_rst(ssbus_rst),
    .din(ss_cpu_back),
    .bus_dout(\iss_cpu.bus_dout ),
    .dout(ss_cpu));
  // cpu:177
  assign n1546 = {flagneg, flagovf};
  // cpu:177
  assign n1548 = {n1546, 1'b1};
  // cpu:177
  assign n1549 = {n1548, flagbrk};
  // cpu:177
  assign n1550 = {n1549, flagdez};
  // cpu:177
  assign n1551 = {n1550, flagirq};
  // cpu:177
  assign n1552 = {n1551, flagzer};
  // cpu:177
  assign n1553 = {n1552, flagcar};
  // cpu:179
  assign n1556 = state == 3'b000;
  // cpu:179
  assign n1557 = n1556 ? 1'b1 : 1'b0;
  // cpu:188
  assign n1562 = ss_cpu[56];
  // cpu:192
  assign n1564 = irqclear_in ? 1'b0 : irqrequest;
  // cpu:190
  assign n1566 = irqrequest_in ? 1'b1 : n1564;
  // cpu:195
  assign n1568 = state == 3'b000;
  // cpu:195
  assign n1569 = n1568 & ce;
  // cpu:195
  assign n1570 = ~dma_active;
  // cpu:195
  assign n1571 = ~cpu_sleep;
  // cpu:195
  assign n1572 = n1571 & n1570;
  // cpu:195
  assign n1573 = n1572 & n1569;
  // cpu:195
  assign n1574 = ~flagirq;
  // cpu:195
  assign n1575 = irqrequest_in | irqrequest;
  // cpu:195
  assign n1576 = n1575 & n1574;
  // cpu:195
  assign n1577 = n1576 & n1573;
  // cpu:195
  assign n1579 = n1577 ? 1'b0 : n1566;
  // cpu:187
  assign n1580 = reset ? n1562 : n1579;
  // cpu:226
  assign n1597 = load_savestate ? 1'b1 : load_savestate_buffer;
  // cpu:236
  assign n1598 = ss_cpu[15:0];
  // cpu:237
  assign n1600 = custom_pcuse ? custom_pcaddr : 16'b1111111110000000;
  // cpu:235
  assign n1601 = load_savestate_buffer ? n1598 : n1600;
  // cpu:243
  assign n1602 = ss_cpu[23:16];
  // cpu:244
  assign n1603 = ss_cpu[31:24];
  // cpu:245
  assign n1604 = ss_cpu[39:32];
  // cpu:246
  assign n1605 = ss_cpu[47:40];
  // cpu:247
  assign n1606 = ss_cpu[55];
  // cpu:248
  assign n1607 = ss_cpu[54];
  // cpu:249
  assign n1608 = ss_cpu[52];
  // cpu:250
  assign n1609 = ss_cpu[51];
  // cpu:251
  assign n1610 = ss_cpu[50];
  // cpu:252
  assign n1611 = ss_cpu[49];
  // cpu:253
  assign n1612 = ss_cpu[48];
  // cpu:274
  assign n1613 = ~dma_active;
  // cpu:274
  assign n1614 = ~cpu_sleep;
  // cpu:274
  assign n1615 = n1614 & n1613;
  // cpu:275
  assign n1616 = ~flagirq;
  // cpu:275
  assign n1617 = irqrequest_in | irqrequest;
  // cpu:275
  assign n1618 = n1617 & n1616;
  // cpu:286
  assign n1620 = pc + 16'b0000000000000001;
  // cpu:275
  assign n1627 = n1618 ? 1'b0 : 1'b1;
  // cpu:275
  assign n1629 = n1618 ? n3960 : 1'b1;
  // cpu:275
  assign n1630 = n1618 ? n3961 : pc;
  // cpu:275
  assign n1631 = n1618 ? pc : n1620;
  // cpu:274
  assign n1633 = n1649 ? 5'b01111 : addressmode;
  // cpu:274
  assign n1635 = n1650 ? 6'b101000 : opcode;
  // cpu:275
  assign n1638 = n1618 ? 3'b010 : 3'b001;
  // cpu:274
  assign n1640 = n1652 ? 3'b010 : instructionstep;
  // cpu:274
  assign n1641 = n1653 ? pc : op16;
  // cpu:274
  assign n1645 = n1615 ? n1627 : 1'b0;
  // cpu:274
  assign n1646 = n1615 ? n1629 : n3960;
  // cpu:274
  assign n1647 = n1615 ? n1630 : n3961;
  // cpu:274
  assign n1648 = n1615 ? n1631 : pc;
  // cpu:274
  assign n1649 = n1618 & n1615;
  // cpu:274
  assign n1650 = n1618 & n1615;
  // cpu:274
  assign n1651 = n1615 ? n1638 : state;
  // cpu:274
  assign n1652 = n1618 & n1615;
  // cpu:274
  assign n1653 = n1618 & n1615;
  // cpu:273
  assign n1657 = state == 3'b000;
  // cpu:300
  assign n1658 = bus_dataread[7:5];
  // cpu:301
  assign n1660 = bus_dataread[4:2];
  // cpu:302
  assign n1662 = bus_dataread[1:0];
  // cpu:312
  assign n1665 = bus_dataread == 8'b00000000;
  // cpu:312
  assign n1667 = pc + 16'b0000000000000001;
  // cpu:313
  assign n1669 = bus_dataread == 8'b00100000;
  // cpu:314
  assign n1671 = bus_dataread == 8'b01000000;
  // cpu:315
  assign n1673 = bus_dataread == 8'b01100000;
  // cpu:318
  assign n1675 = bus_dataread == 8'b00010010;
  // cpu:319
  assign n1677 = bus_dataread == 8'b00110010;
  // cpu:320
  assign n1679 = bus_dataread == 8'b01010010;
  // cpu:321
  assign n1681 = bus_dataread == 8'b01110010;
  // cpu:322
  assign n1683 = bus_dataread == 8'b10010010;
  // cpu:323
  assign n1685 = bus_dataread == 8'b10110010;
  // cpu:324
  assign n1687 = bus_dataread == 8'b11010010;
  // cpu:325
  assign n1689 = bus_dataread == 8'b11110010;
  // cpu:327
  assign n1691 = bus_dataread == 8'b01111100;
  // cpu:329
  assign n1693 = bus_dataread == 8'b10001001;
  // cpu:330
  assign n1695 = bus_dataread == 8'b00110100;
  // cpu:331
  assign n1697 = bus_dataread == 8'b00111100;
  // cpu:333
  assign n1699 = bus_dataread == 8'b00000100;
  // cpu:334
  assign n1701 = bus_dataread == 8'b00001100;
  // cpu:336
  assign n1703 = bus_dataread == 8'b00010100;
  // cpu:337
  assign n1705 = bus_dataread == 8'b00011100;
  // cpu:339
  assign n1707 = bus_dataread == 8'b01100100;
  // cpu:340
  assign n1709 = bus_dataread == 8'b10011100;
  // cpu:341
  assign n1711 = bus_dataread == 8'b01110100;
  // cpu:342
  assign n1713 = bus_dataread == 8'b10011110;
  // cpu:344
  assign n1715 = bus_dataread == 8'b10000000;
  // cpu:346
  assign n1717 = bus_dataread == 8'b00011010;
  // cpu:346
  assign n1719 = rega + 8'b00000001;
  // cpu:347
  assign n1721 = bus_dataread == 8'b00111010;
  // cpu:347
  assign n1723 = rega - 8'b00000001;
  // cpu:348
  assign n1725 = bus_dataread == 8'b01011010;
  // cpu:349
  assign n1727 = bus_dataread == 8'b01111010;
  // cpu:350
  assign n1729 = bus_dataread == 8'b11011010;
  // cpu:351
  assign n1731 = bus_dataread == 8'b11111010;
  // cpu:353
  assign n1732 = bus_dataread[4:0];
  // cpu:353
  assign n1734 = n1732 == 5'b10000;
  // cpu:355
  assign n1735 = bus_dataread[7:6];
  // cpu:356
  assign n1736 = bus_dataread[5];
  // cpu:356
  assign n1737 = flagneg == n1736;
  // cpu:356
  assign n1740 = n1737 ? 1'b1 : 1'b0;
  // cpu:356
  assign n1742 = n1735 == 2'b00;
  // cpu:357
  assign n1743 = bus_dataread[5];
  // cpu:357
  assign n1744 = flagovf == n1743;
  // cpu:357
  assign n1747 = n1744 ? 1'b1 : 1'b0;
  // cpu:357
  assign n1749 = n1735 == 2'b01;
  // cpu:358
  assign n1750 = bus_dataread[5];
  // cpu:358
  assign n1751 = flagcar == n1750;
  // cpu:358
  assign n1754 = n1751 ? 1'b1 : 1'b0;
  // cpu:358
  assign n1756 = n1735 == 2'b10;
  // cpu:359
  assign n1757 = bus_dataread[5];
  // cpu:359
  assign n1758 = flagzer == n1757;
  // cpu:359
  assign n1761 = n1758 ? 1'b1 : 1'b0;
  // cpu:359
  assign n1763 = n1735 == 2'b11;
  // cpu:355
  assign n1764 = {n1763, n1756, n1749, n1742};
  // cpu:355
  always @*
    case (n1764)
      4'b1000: n1766 = n1761;
      4'b0100: n1766 = n1754;
      4'b0010: n1766 = n1747;
      4'b0001: n1766 = n1740;
      default: n1766 = 1'b0;
    endcase
  // cpu:366
  assign n1767 = bus_dataread[3:0];
  // cpu:366
  assign n1769 = n1767 == 4'b1000;
  // cpu:368
  assign n1770 = bus_dataread[7:4];
  // cpu:369
  assign n1772 = n1770 == 4'b0000;
  // cpu:370
  assign n1774 = n1770 == 4'b0001;
  // cpu:371
  assign n1776 = n1770 == 4'b0010;
  // cpu:372
  assign n1778 = n1770 == 4'b0011;
  // cpu:373
  assign n1780 = n1770 == 4'b0100;
  // cpu:374
  assign n1782 = n1770 == 4'b0101;
  // cpu:375
  assign n1784 = n1770 == 4'b0110;
  // cpu:376
  assign n1786 = n1770 == 4'b0111;
  // cpu:377
  assign n1788 = regy - 8'b00000001;
  // cpu:377
  assign n1790 = n1770 == 4'b1000;
  // cpu:378
  assign n1792 = n1770 == 4'b1001;
  // cpu:379
  assign n1794 = n1770 == 4'b1010;
  // cpu:380
  assign n1796 = n1770 == 4'b1011;
  // cpu:381
  assign n1798 = regy + 8'b00000001;
  // cpu:381
  assign n1800 = n1770 == 4'b1100;
  // cpu:382
  assign n1802 = n1770 == 4'b1101;
  // cpu:383
  assign n1804 = regx + 8'b00000001;
  // cpu:383
  assign n1806 = n1770 == 4'b1110;
  // cpu:384
  assign n1808 = n1770 == 4'b1111;
  // cpu:368
  assign n1809 = {n1808, n1806, n1802, n1800, n1796, n1794, n1792, n1790, n1786, n1784, n1782, n1780, n1778, n1776, n1774, n1772};
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1811 = flagovf;
      16'b0100000000000000: n1811 = flagovf;
      16'b0010000000000000: n1811 = flagovf;
      16'b0001000000000000: n1811 = flagovf;
      16'b0000100000000000: n1811 = 1'b0;
      16'b0000010000000000: n1811 = flagovf;
      16'b0000001000000000: n1811 = flagovf;
      16'b0000000100000000: n1811 = flagovf;
      16'b0000000010000000: n1811 = flagovf;
      16'b0000000001000000: n1811 = flagovf;
      16'b0000000000100000: n1811 = flagovf;
      16'b0000000000010000: n1811 = flagovf;
      16'b0000000000001000: n1811 = flagovf;
      16'b0000000000000100: n1811 = flagovf;
      16'b0000000000000010: n1811 = flagovf;
      16'b0000000000000001: n1811 = flagovf;
      default: n1811 = flagovf;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1814 = 1'b1;
      16'b0100000000000000: n1814 = flagdez;
      16'b0010000000000000: n1814 = 1'b0;
      16'b0001000000000000: n1814 = flagdez;
      16'b0000100000000000: n1814 = flagdez;
      16'b0000010000000000: n1814 = flagdez;
      16'b0000001000000000: n1814 = flagdez;
      16'b0000000100000000: n1814 = flagdez;
      16'b0000000010000000: n1814 = flagdez;
      16'b0000000001000000: n1814 = flagdez;
      16'b0000000000100000: n1814 = flagdez;
      16'b0000000000010000: n1814 = flagdez;
      16'b0000000000001000: n1814 = flagdez;
      16'b0000000000000100: n1814 = flagdez;
      16'b0000000000000010: n1814 = flagdez;
      16'b0000000000000001: n1814 = flagdez;
      default: n1814 = flagdez;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1817 = flagirq;
      16'b0100000000000000: n1817 = flagirq;
      16'b0010000000000000: n1817 = flagirq;
      16'b0001000000000000: n1817 = flagirq;
      16'b0000100000000000: n1817 = flagirq;
      16'b0000010000000000: n1817 = flagirq;
      16'b0000001000000000: n1817 = flagirq;
      16'b0000000100000000: n1817 = flagirq;
      16'b0000000010000000: n1817 = 1'b1;
      16'b0000000001000000: n1817 = flagirq;
      16'b0000000000100000: n1817 = 1'b0;
      16'b0000000000010000: n1817 = flagirq;
      16'b0000000000001000: n1817 = flagirq;
      16'b0000000000000100: n1817 = flagirq;
      16'b0000000000000010: n1817 = flagirq;
      16'b0000000000000001: n1817 = flagirq;
      default: n1817 = flagirq;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1820 = flagcar;
      16'b0100000000000000: n1820 = flagcar;
      16'b0010000000000000: n1820 = flagcar;
      16'b0001000000000000: n1820 = flagcar;
      16'b0000100000000000: n1820 = flagcar;
      16'b0000010000000000: n1820 = flagcar;
      16'b0000001000000000: n1820 = flagcar;
      16'b0000000100000000: n1820 = flagcar;
      16'b0000000010000000: n1820 = flagcar;
      16'b0000000001000000: n1820 = flagcar;
      16'b0000000000100000: n1820 = flagcar;
      16'b0000000000010000: n1820 = flagcar;
      16'b0000000000001000: n1820 = 1'b1;
      16'b0000000000000100: n1820 = flagcar;
      16'b0000000000000010: n1820 = 1'b0;
      16'b0000000000000001: n1820 = flagcar;
      default: n1820 = flagcar;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1826 = 5'b10001;
      16'b0100000000000000: n1826 = 5'b10001;
      16'b0010000000000000: n1826 = 5'b10001;
      16'b0001000000000000: n1826 = 5'b10001;
      16'b0000100000000000: n1826 = 5'b10001;
      16'b0000010000000000: n1826 = 5'b10001;
      16'b0000001000000000: n1826 = 5'b10001;
      16'b0000000100000000: n1826 = 5'b10001;
      16'b0000000010000000: n1826 = 5'b10001;
      16'b0000000001000000: n1826 = 5'b01110;
      16'b0000000000100000: n1826 = 5'b10001;
      16'b0000000000010000: n1826 = 5'b01101;
      16'b0000000000001000: n1826 = 5'b10001;
      16'b0000000000000100: n1826 = 5'b01110;
      16'b0000000000000010: n1826 = 5'b10001;
      16'b0000000000000001: n1826 = 5'b01101;
      default: n1826 = 5'b10001;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1844 = 6'b010011;
      16'b0100000000000000: n1844 = 6'b001011;
      16'b0010000000000000: n1844 = 6'b010010;
      16'b0001000000000000: n1844 = 6'b001010;
      16'b0000100000000000: n1844 = 6'b010001;
      16'b0000010000000000: n1844 = 6'b001010;
      16'b0000001000000000: n1844 = 6'b000011;
      16'b0000000100000000: n1844 = 6'b001010;
      16'b0000000010000000: n1844 = 6'b010000;
      16'b0000000001000000: n1844 = 6'b000011;
      16'b0000000000100000: n1844 = 6'b001111;
      16'b0000000000010000: n1844 = 6'b001110;
      16'b0000000000001000: n1844 = 6'b010100;
      16'b0000000000000100: n1844 = 6'b100101;
      16'b0000000000000010: n1844 = 6'b001101;
      16'b0000000000000001: n1844 = 6'b001100;
      default: n1844 = 6'b101010;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1850 = 3'b000;
      16'b0100000000000000: n1850 = 3'b000;
      16'b0010000000000000: n1850 = 3'b000;
      16'b0001000000000000: n1850 = 3'b000;
      16'b0000100000000000: n1850 = 3'b000;
      16'b0000010000000000: n1850 = 3'b000;
      16'b0000001000000000: n1850 = 3'b000;
      16'b0000000100000000: n1850 = 3'b000;
      16'b0000000010000000: n1850 = 3'b000;
      16'b0000000001000000: n1850 = 3'b001;
      16'b0000000000100000: n1850 = 3'b000;
      16'b0000000000010000: n1850 = 3'b001;
      16'b0000000000001000: n1850 = 3'b000;
      16'b0000000000000100: n1850 = 3'b001;
      16'b0000000000000010: n1850 = 3'b000;
      16'b0000000000000001: n1850 = 3'b001;
      default: n1850 = 3'b000;
    endcase
  // cpu:368
  always @*
    case (n1809)
      16'b1000000000000000: n1851 = op8;
      16'b0100000000000000: n1851 = n1804;
      16'b0010000000000000: n1851 = op8;
      16'b0001000000000000: n1851 = n1798;
      16'b0000100000000000: n1851 = op8;
      16'b0000010000000000: n1851 = rega;
      16'b0000001000000000: n1851 = regy;
      16'b0000000100000000: n1851 = n1788;
      16'b0000000010000000: n1851 = op8;
      16'b0000000001000000: n1851 = op8;
      16'b0000000000100000: n1851 = op8;
      16'b0000000000010000: n1851 = rega;
      16'b0000000000001000: n1851 = op8;
      16'b0000000000000100: n1851 = op8;
      16'b0000000000000010: n1851 = op8;
      16'b0000000000000001: n1851 = regp;
      default: n1851 = op8;
    endcase
  // cpu:388
  assign n1852 = bus_dataread[3:0];
  // cpu:388
  assign n1854 = n1852 == 4'b1010;
  // cpu:388
  assign n1855 = bus_dataread[7];
  // cpu:388
  assign n1856 = n1855 & n1854;
  // cpu:390
  assign n1857 = bus_dataread[7:4];
  // cpu:391
  assign n1859 = n1857 == 4'b1000;
  // cpu:392
  assign n1861 = n1857 == 4'b1001;
  // cpu:393
  assign n1863 = n1857 == 4'b1010;
  // cpu:394
  assign n1865 = n1857 == 4'b1011;
  // cpu:395
  assign n1867 = regx - 8'b00000001;
  // cpu:395
  assign n1869 = n1857 == 4'b1100;
  // cpu:396
  assign n1871 = n1857 == 4'b1101;
  // cpu:397
  assign n1873 = n1857 == 4'b1110;
  // cpu:398
  assign n1875 = n1857 == 4'b1111;
  // cpu:390
  assign n1876 = {n1875, n1873, n1871, n1869, n1865, n1863, n1861, n1859};
  // cpu:390
  always @*
    case (n1876)
      8'b10000000: n1886 = 6'b101010;
      8'b01000000: n1886 = 6'b010101;
      8'b00100000: n1886 = 6'b101010;
      8'b00010000: n1886 = 6'b001011;
      8'b00001000: n1886 = 6'b001011;
      8'b00000100: n1886 = 6'b001011;
      8'b00000010: n1886 = 6'b100100;
      8'b00000001: n1886 = 6'b000011;
      default: n1886 = 6'b101010;
    endcase
  // cpu:390
  always @*
    case (n1876)
      8'b10000000: n1887 = op8;
      8'b01000000: n1887 = op8;
      8'b00100000: n1887 = op8;
      8'b00010000: n1887 = n1867;
      8'b00001000: n1887 = regs;
      8'b00000100: n1887 = rega;
      8'b00000010: n1887 = regx;
      8'b00000001: n1887 = regx;
      default: n1887 = op8;
    endcase
  // cpu:407
  assign n1889 = n1660 == 3'b000;
  // cpu:408
  assign n1891 = n1660 == 3'b001;
  // cpu:409
  assign n1893 = n1660 == 3'b010;
  // cpu:410
  assign n1895 = n1660 == 3'b011;
  // cpu:411
  assign n1897 = n1660 == 3'b100;
  // cpu:412
  assign n1899 = n1660 == 3'b101;
  // cpu:413
  assign n1901 = n1660 == 3'b110;
  // cpu:414
  assign n1903 = n1660 == 3'b111;
  // cpu:406
  assign n1904 = {n1903, n1901, n1899, n1897, n1895, n1893, n1891, n1889};
  // cpu:406
  always @*
    case (n1904)
      8'b10000000: n1914 = 5'b01000;
      8'b01000000: n1914 = 5'b10001;
      8'b00100000: n1914 = 5'b00011;
      8'b00010000: n1914 = 5'b10001;
      8'b00001000: n1914 = 5'b00111;
      8'b00000100: n1914 = 5'b10001;
      8'b00000010: n1914 = 5'b00001;
      8'b00000001: n1914 = 5'b00000;
      default: n1914 = 5'bX;
    endcase
  // cpu:406
  always @*
    case (n1904)
      8'b10000000: n1922 = 3'b011;
      8'b01000000: n1922 = 3'b000;
      8'b00100000: n1922 = 3'b010;
      8'b00010000: n1922 = 3'b000;
      8'b00001000: n1922 = 3'b011;
      8'b00000100: n1922 = 3'b000;
      8'b00000010: n1922 = 3'b010;
      8'b00000001: n1922 = 3'b001;
      default: n1922 = 3'bX;
    endcase
  // cpu:418
  assign n1924 = n1658 == 3'b000;
  // cpu:419
  assign n1926 = n1658 == 3'b001;
  // cpu:420
  assign n1928 = n1658 == 3'b010;
  // cpu:421
  assign n1930 = n1658 == 3'b011;
  // cpu:422
  assign n1932 = n1658 == 3'b100;
  // cpu:423
  assign n1934 = n1658 == 3'b101;
  // cpu:424
  assign n1936 = n1658 == 3'b110;
  // cpu:425
  assign n1938 = n1658 == 3'b111;
  // cpu:417
  assign n1939 = {n1938, n1936, n1934, n1932, n1930, n1928, n1926, n1924};
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1942 = n1914;
      8'b01000000: n1942 = n1914;
      8'b00100000: n1942 = n1914;
      8'b00010000: n1942 = n1914;
      8'b00001000: n1942 = 5'b01010;
      8'b00000100: n1942 = n1914;
      8'b00000010: n1942 = n1914;
      8'b00000001: n1942 = n1914;
      default: n1942 = 5'bX;
    endcase
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1952 = 6'b100110;
      8'b01000000: n1952 = 6'b100110;
      8'b00100000: n1952 = 6'b001010;
      8'b00010000: n1952 = 6'b010110;
      8'b00001000: n1952 = 6'b000101;
      8'b00000100: n1952 = 6'b000101;
      8'b00000010: n1952 = 6'b000110;
      8'b00000001: n1952 = 6'b101010;
      default: n1952 = 6'bX;
    endcase
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1955 = n1922;
      8'b01000000: n1955 = n1922;
      8'b00100000: n1955 = n1922;
      8'b00010000: n1955 = n1922;
      8'b00001000: n1955 = 3'b100;
      8'b00000100: n1955 = n1922;
      8'b00000010: n1955 = n1922;
      8'b00000001: n1955 = n1922;
      default: n1955 = 3'bX;
    endcase
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1957 = op8;
      8'b01000000: n1957 = op8;
      8'b00100000: n1957 = op8;
      8'b00010000: n1957 = regy;
      8'b00001000: n1957 = op8;
      8'b00000100: n1957 = op8;
      8'b00000010: n1957 = op8;
      8'b00000001: n1957 = op8;
      default: n1957 = 8'bX;
    endcase
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1961 = 1'b0;
      8'b01000000: n1961 = 1'b0;
      8'b00100000: n1961 = 1'b0;
      8'b00010000: n1961 = 1'b1;
      8'b00001000: n1961 = 1'b0;
      8'b00000100: n1961 = 1'b0;
      8'b00000010: n1961 = 1'b0;
      8'b00000001: n1961 = 1'b0;
      default: n1961 = 1'bX;
    endcase
  // cpu:417
  always @*
    case (n1939)
      8'b10000000: n1963 = regx;
      8'b01000000: n1963 = regy;
      8'b00100000: n1963 = opsecond;
      8'b00010000: n1963 = opsecond;
      8'b00001000: n1963 = opsecond;
      8'b00000100: n1963 = opsecond;
      8'b00000010: n1963 = opsecond;
      8'b00000001: n1963 = opsecond;
      default: n1963 = 8'bX;
    endcase
  // cpu:405
  assign n1965 = n1662 == 2'b00;
  // cpu:430
  assign n1967 = n1660 == 3'b000;
  // cpu:431
  assign n1969 = n1660 == 3'b001;
  // cpu:432
  assign n1971 = n1660 == 3'b010;
  // cpu:433
  assign n1973 = n1660 == 3'b011;
  // cpu:434
  assign n1975 = n1660 == 3'b100;
  // cpu:435
  assign n1977 = n1660 == 3'b101;
  // cpu:436
  assign n1979 = n1660 == 3'b110;
  // cpu:437
  assign n1981 = n1660 == 3'b111;
  // cpu:429
  assign n1982 = {n1981, n1979, n1977, n1975, n1973, n1971, n1969, n1967};
  // cpu:429
  always @*
    case (n1982)
      8'b10000000: n1992 = 5'b01000;
      8'b01000000: n1992 = 5'b01001;
      8'b00100000: n1992 = 5'b00011;
      8'b00010000: n1992 = 5'b00110;
      8'b00001000: n1992 = 5'b00111;
      8'b00000100: n1992 = 5'b00000;
      8'b00000010: n1992 = 5'b00001;
      8'b00000001: n1992 = 5'b00010;
      default: n1992 = 5'bX;
    endcase
  // cpu:429
  always @*
    case (n1982)
      8'b10000000: n2002 = 3'b011;
      8'b01000000: n2002 = 3'b011;
      8'b00100000: n2002 = 3'b010;
      8'b00010000: n2002 = 3'b100;
      8'b00001000: n2002 = 3'b011;
      8'b00000100: n2002 = 3'b001;
      8'b00000010: n2002 = 3'b010;
      8'b00000001: n2002 = 3'b100;
      default: n2002 = 3'bX;
    endcase
  // cpu:441
  assign n2004 = n1658 == 3'b000;
  // cpu:442
  assign n2006 = n1658 == 3'b001;
  // cpu:443
  assign n2008 = n1658 == 3'b010;
  // cpu:444
  assign n2010 = n1658 == 3'b011;
  // cpu:445
  assign n2012 = n1658 == 3'b100;
  // cpu:446
  assign n2014 = n1658 == 3'b101;
  // cpu:447
  assign n2016 = n1658 == 3'b110;
  // cpu:448
  assign n2018 = n1658 == 3'b111;
  // cpu:440
  assign n2019 = {n2018, n2016, n2014, n2012, n2010, n2008, n2006, n2004};
  // cpu:440
  always @*
    case (n2019)
      8'b10000000: n2029 = 6'b000100;
      8'b01000000: n2029 = 6'b100110;
      8'b00100000: n2029 = 6'b000011;
      8'b00010000: n2029 = 6'b000010;
      8'b00001000: n2029 = 6'b000001;
      8'b00000100: n2029 = 6'b000000;
      8'b00000010: n2029 = 6'b000111;
      8'b00000001: n2029 = 6'b100001;
      default: n2029 = 6'bX;
    endcase
  // cpu:440
  always @*
    case (n2019)
      8'b10000000: n2031 = op8;
      8'b01000000: n2031 = op8;
      8'b00100000: n2031 = op8;
      8'b00010000: n2031 = rega;
      8'b00001000: n2031 = op8;
      8'b00000100: n2031 = op8;
      8'b00000010: n2031 = op8;
      8'b00000001: n2031 = op8;
      default: n2031 = 8'bX;
    endcase
  // cpu:440
  always @*
    case (n2019)
      8'b10000000: n2035 = 1'b0;
      8'b01000000: n2035 = 1'b0;
      8'b00100000: n2035 = 1'b0;
      8'b00010000: n2035 = 1'b1;
      8'b00001000: n2035 = 1'b0;
      8'b00000100: n2035 = 1'b0;
      8'b00000010: n2035 = 1'b0;
      8'b00000001: n2035 = 1'b0;
      default: n2035 = 1'bX;
    endcase
  // cpu:440
  always @*
    case (n2019)
      8'b10000000: n2037 = opsecond;
      8'b01000000: n2037 = rega;
      8'b00100000: n2037 = opsecond;
      8'b00010000: n2037 = opsecond;
      8'b00001000: n2037 = opsecond;
      8'b00000100: n2037 = opsecond;
      8'b00000010: n2037 = opsecond;
      8'b00000001: n2037 = opsecond;
      default: n2037 = 8'bX;
    endcase
  // cpu:428
  assign n2039 = n1662 == 2'b01;
  // cpu:453
  assign n2041 = n1660 == 3'b000;
  // cpu:454
  assign n2043 = n1660 == 3'b001;
  // cpu:455
  assign n2045 = n1660 == 3'b010;
  // cpu:456
  assign n2047 = n1660 == 3'b011;
  // cpu:457
  assign n2049 = n1660 == 3'b100;
  // cpu:458
  assign n2051 = n1660 == 3'b101;
  // cpu:459
  assign n2053 = n1660 == 3'b110;
  // cpu:460
  assign n2055 = n1660 == 3'b111;
  // cpu:452
  assign n2056 = {n2055, n2053, n2051, n2049, n2047, n2045, n2043, n2041};
  // cpu:452
  always @*
    case (n2056)
      8'b10000000: n2066 = 5'b01000;
      8'b01000000: n2066 = 5'b10001;
      8'b00100000: n2066 = 5'b00011;
      8'b00010000: n2066 = 5'b10001;
      8'b00001000: n2066 = 5'b00111;
      8'b00000100: n2066 = 5'b01100;
      8'b00000010: n2066 = 5'b00001;
      8'b00000001: n2066 = 5'b00000;
      default: n2066 = 5'bX;
    endcase
  // cpu:452
  always @*
    case (n2056)
      8'b10000000: n2074 = 3'b011;
      8'b01000000: n2074 = 3'b000;
      8'b00100000: n2074 = 3'b010;
      8'b00010000: n2074 = 3'b000;
      8'b00001000: n2074 = 3'b011;
      8'b00000100: n2074 = 3'b000;
      8'b00000010: n2074 = 3'b010;
      8'b00000001: n2074 = 3'b001;
      default: n2074 = 3'bX;
    endcase
  // cpu:452
  always @*
    case (n2056)
      8'b10000000: n2076 = op8;
      8'b01000000: n2076 = op8;
      8'b00100000: n2076 = op8;
      8'b00010000: n2076 = op8;
      8'b00001000: n2076 = op8;
      8'b00000100: n2076 = rega;
      8'b00000010: n2076 = op8;
      8'b00000001: n2076 = op8;
      default: n2076 = 8'bX;
    endcase
  // cpu:464
  assign n2078 = n1658 == 3'b000;
  // cpu:465
  assign n2080 = n1658 == 3'b001;
  // cpu:466
  assign n2082 = n1658 == 3'b010;
  // cpu:467
  assign n2084 = n1658 == 3'b011;
  // cpu:471
  assign n2085 = {29'b0, n1660};  // uext
  // cpu:471
  assign n2087 = n2085 == 32'b00000000000000000000000000000101;
  // cpu:471
  assign n2089 = n2087 ? 5'b00100 : n2066;
  // cpu:468
  assign n2091 = n1658 == 3'b100;
  // cpu:475
  assign n2092 = {29'b0, n1660};  // uext
  // cpu:475
  assign n2094 = n2092 == 32'b00000000000000000000000000000101;
  // cpu:475
  assign n2096 = n2094 ? 5'b00100 : n2066;
  // cpu:476
  assign n2097 = {29'b0, n1660};  // uext
  // cpu:476
  assign n2099 = n2097 == 32'b00000000000000000000000000000111;
  // cpu:476
  assign n2101 = n2099 ? 5'b01001 : n2096;
  // cpu:473
  assign n2103 = n1658 == 3'b101;
  // cpu:478
  assign n2105 = n1658 == 3'b110;
  // cpu:479
  assign n2107 = n1658 == 3'b111;
  // cpu:463
  assign n2108 = {n2107, n2105, n2103, n2091, n2084, n2082, n2080, n2078};
  // cpu:463
  always @*
    case (n2108)
      8'b10000000: n2110 = n2066;
      8'b01000000: n2110 = n2066;
      8'b00100000: n2110 = n2101;
      8'b00010000: n2110 = n2089;
      8'b00001000: n2110 = n2066;
      8'b00000100: n2110 = n2066;
      8'b00000010: n2110 = n2066;
      8'b00000001: n2110 = n2066;
      default: n2110 = 5'bX;
    endcase
  // cpu:463
  always @*
    case (n2108)
      8'b10000000: n2120 = 6'b011110;
      8'b01000000: n2120 = 6'b011101;
      8'b00100000: n2120 = 6'b001011;
      8'b00010000: n2120 = 6'b011100;
      8'b00001000: n2120 = 6'b011011;
      8'b00000100: n2120 = 6'b011010;
      8'b00000010: n2120 = 6'b011001;
      8'b00000001: n2120 = 6'b011000;
      default: n2120 = 6'bX;
    endcase
  // cpu:463
  always @*
    case (n2108)
      8'b10000000: n2122 = n2076;
      8'b01000000: n2122 = n2076;
      8'b00100000: n2122 = n2076;
      8'b00010000: n2122 = regx;
      8'b00001000: n2122 = n2076;
      8'b00000100: n2122 = n2076;
      8'b00000010: n2122 = n2076;
      8'b00000001: n2122 = n2076;
      default: n2122 = 8'bX;
    endcase
  // cpu:463
  always @*
    case (n2108)
      8'b10000000: n2126 = 1'b0;
      8'b01000000: n2126 = 1'b0;
      8'b00100000: n2126 = 1'b0;
      8'b00010000: n2126 = 1'b1;
      8'b00001000: n2126 = 1'b0;
      8'b00000100: n2126 = 1'b0;
      8'b00000010: n2126 = 1'b0;
      8'b00000001: n2126 = 1'b0;
      default: n2126 = 1'bX;
    endcase
  // cpu:451
  assign n2128 = n1662 == 2'b10;
  // cpu:482
  assign n2164 = n1662 == 2'b11;
  // cpu:404
  assign n2165 = {n2164, n2128, n2039, n1965};
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2168 = 5'b10001;
      4'b0100: n2168 = n2110;
      4'b0010: n2168 = n1992;
      4'b0001: n2168 = n1942;
      default: n2168 = 5'bX;
    endcase
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2171 = 6'b101010;
      4'b0100: n2171 = n2120;
      4'b0010: n2171 = n2029;
      4'b0001: n2171 = n1952;
      default: n2171 = 6'bX;
    endcase
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2174 = 3'b000;
      4'b0100: n2174 = n2074;
      4'b0010: n2174 = n2002;
      4'b0001: n2174 = n1955;
      default: n2174 = 3'bX;
    endcase
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2176 = op8;
      4'b0100: n2176 = n2122;
      4'b0010: n2176 = n2031;
      4'b0001: n2176 = n1957;
      default: n2176 = 8'bX;
    endcase
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2179 = 1'b0;
      4'b0100: n2179 = n2126;
      4'b0010: n2179 = n2035;
      4'b0001: n2179 = n1961;
      default: n2179 = 1'bX;
    endcase
  // cpu:404
  always @*
    case (n2165)
      4'b1000: n2181 = opsecond;
      4'b0100: n2181 = opsecond;
      4'b0010: n2181 = n2037;
      4'b0001: n2181 = n1963;
      default: n2181 = 8'bX;
    endcase
  // cpu:388
  assign n2183 = n1856 ? 5'b10001 : n2168;
  // cpu:388
  assign n2184 = n1856 ? n1886 : n2171;
  // cpu:388
  assign n2186 = n1856 ? 3'b000 : n2174;
  // cpu:388
  assign n2187 = n1856 ? n1887 : n2176;
  // cpu:388
  assign n2189 = n1856 ? 1'b0 : n2179;
  // cpu:388
  assign n2190 = n1856 ? opsecond : n2181;
  // cpu:366
  assign n2191 = n1769 ? n1811 : flagovf;
  // cpu:366
  assign n2192 = n1769 ? n1814 : flagdez;
  // cpu:366
  assign n2193 = n1769 ? n1817 : flagirq;
  // cpu:366
  assign n2194 = n1769 ? n1820 : flagcar;
  // cpu:366
  assign n2195 = n1769 ? n1826 : n2183;
  // cpu:366
  assign n2196 = n1769 ? n1844 : n2184;
  // cpu:366
  assign n2197 = n1769 ? n1850 : n2186;
  // cpu:366
  assign n2198 = n1769 ? n1851 : n2187;
  // cpu:366
  assign n2200 = n1769 ? 1'b0 : n2189;
  // cpu:366
  assign n2201 = n1769 ? opsecond : n2190;
  // cpu:353
  assign n2202 = n1734 ? flagovf : n2191;
  // cpu:353
  assign n2203 = n1734 ? flagdez : n2192;
  // cpu:353
  assign n2204 = n1734 ? flagirq : n2193;
  // cpu:353
  assign n2205 = n1734 ? flagcar : n2194;
  // cpu:353
  assign n2207 = n1734 ? 5'b00000 : n2195;
  // cpu:353
  assign n2209 = n1734 ? 6'b100011 : n2196;
  // cpu:353
  assign n2211 = n1734 ? 3'b001 : n2197;
  // cpu:353
  assign n2212 = n1734 ? op8 : n2198;
  // cpu:353
  assign n2214 = n1734 ? n1766 : 1'b0;
  // cpu:353
  assign n2216 = n1734 ? 1'b0 : n2200;
  // cpu:353
  assign n2217 = n1734 ? opsecond : n2201;
  // cpu:351
  assign n2218 = n1731 ? flagovf : n2202;
  // cpu:351
  assign n2219 = n1731 ? flagdez : n2203;
  // cpu:351
  assign n2220 = n1731 ? flagirq : n2204;
  // cpu:351
  assign n2221 = n1731 ? flagcar : n2205;
  // cpu:351
  assign n2223 = n1731 ? 5'b01110 : n2207;
  // cpu:351
  assign n2225 = n1731 ? 6'b001011 : n2209;
  // cpu:351
  assign n2227 = n1731 ? 3'b001 : n2211;
  // cpu:351
  assign n2228 = n1731 ? op8 : n2212;
  // cpu:351
  assign n2230 = n1731 ? 1'b0 : n2214;
  // cpu:351
  assign n2232 = n1731 ? 1'b0 : n2216;
  // cpu:351
  assign n2233 = n1731 ? opsecond : n2217;
  // cpu:350
  assign n2234 = n1729 ? flagovf : n2218;
  // cpu:350
  assign n2235 = n1729 ? flagdez : n2219;
  // cpu:350
  assign n2236 = n1729 ? flagirq : n2220;
  // cpu:350
  assign n2237 = n1729 ? flagcar : n2221;
  // cpu:350
  assign n2239 = n1729 ? 5'b01101 : n2223;
  // cpu:350
  assign n2241 = n1729 ? 6'b101010 : n2225;
  // cpu:350
  assign n2243 = n1729 ? 3'b001 : n2227;
  // cpu:350
  assign n2244 = n1729 ? regx : n2228;
  // cpu:350
  assign n2246 = n1729 ? 1'b0 : n2230;
  // cpu:350
  assign n2248 = n1729 ? 1'b0 : n2232;
  // cpu:350
  assign n2249 = n1729 ? opsecond : n2233;
  // cpu:349
  assign n2250 = n1727 ? flagovf : n2234;
  // cpu:349
  assign n2251 = n1727 ? flagdez : n2235;
  // cpu:349
  assign n2252 = n1727 ? flagirq : n2236;
  // cpu:349
  assign n2253 = n1727 ? flagcar : n2237;
  // cpu:349
  assign n2255 = n1727 ? 5'b01110 : n2239;
  // cpu:349
  assign n2257 = n1727 ? 6'b001010 : n2241;
  // cpu:349
  assign n2259 = n1727 ? 3'b001 : n2243;
  // cpu:349
  assign n2260 = n1727 ? op8 : n2244;
  // cpu:349
  assign n2262 = n1727 ? 1'b0 : n2246;
  // cpu:349
  assign n2264 = n1727 ? 1'b0 : n2248;
  // cpu:349
  assign n2265 = n1727 ? opsecond : n2249;
  // cpu:348
  assign n2266 = n1725 ? flagovf : n2250;
  // cpu:348
  assign n2267 = n1725 ? flagdez : n2251;
  // cpu:348
  assign n2268 = n1725 ? flagirq : n2252;
  // cpu:348
  assign n2269 = n1725 ? flagcar : n2253;
  // cpu:348
  assign n2271 = n1725 ? 5'b01101 : n2255;
  // cpu:348
  assign n2273 = n1725 ? 6'b101010 : n2257;
  // cpu:348
  assign n2275 = n1725 ? 3'b001 : n2259;
  // cpu:348
  assign n2276 = n1725 ? regy : n2260;
  // cpu:348
  assign n2278 = n1725 ? 1'b0 : n2262;
  // cpu:348
  assign n2280 = n1725 ? 1'b0 : n2264;
  // cpu:348
  assign n2281 = n1725 ? opsecond : n2265;
  // cpu:347
  assign n2282 = n1721 ? flagovf : n2266;
  // cpu:347
  assign n2283 = n1721 ? flagdez : n2267;
  // cpu:347
  assign n2284 = n1721 ? flagirq : n2268;
  // cpu:347
  assign n2285 = n1721 ? flagcar : n2269;
  // cpu:347
  assign n2287 = n1721 ? 5'b10001 : n2271;
  // cpu:347
  assign n2289 = n1721 ? 6'b000011 : n2273;
  // cpu:347
  assign n2291 = n1721 ? 3'b000 : n2275;
  // cpu:347
  assign n2292 = n1721 ? n1723 : n2276;
  // cpu:347
  assign n2294 = n1721 ? 1'b0 : n2278;
  // cpu:347
  assign n2296 = n1721 ? 1'b0 : n2280;
  // cpu:347
  assign n2297 = n1721 ? opsecond : n2281;
  // cpu:346
  assign n2298 = n1717 ? flagovf : n2282;
  // cpu:346
  assign n2299 = n1717 ? flagdez : n2283;
  // cpu:346
  assign n2300 = n1717 ? flagirq : n2284;
  // cpu:346
  assign n2301 = n1717 ? flagcar : n2285;
  // cpu:346
  assign n2303 = n1717 ? 5'b10001 : n2287;
  // cpu:346
  assign n2305 = n1717 ? 6'b000011 : n2289;
  // cpu:346
  assign n2307 = n1717 ? 3'b000 : n2291;
  // cpu:346
  assign n2308 = n1717 ? n1719 : n2292;
  // cpu:346
  assign n2310 = n1717 ? 1'b0 : n2294;
  // cpu:346
  assign n2312 = n1717 ? 1'b0 : n2296;
  // cpu:346
  assign n2313 = n1717 ? opsecond : n2297;
  // cpu:344
  assign n2314 = n1715 ? flagovf : n2298;
  // cpu:344
  assign n2315 = n1715 ? flagdez : n2299;
  // cpu:344
  assign n2316 = n1715 ? flagirq : n2300;
  // cpu:344
  assign n2317 = n1715 ? flagcar : n2301;
  // cpu:344
  assign n2319 = n1715 ? 5'b00000 : n2303;
  // cpu:344
  assign n2321 = n1715 ? 6'b100011 : n2305;
  // cpu:344
  assign n2323 = n1715 ? 3'b001 : n2307;
  // cpu:344
  assign n2324 = n1715 ? op8 : n2308;
  // cpu:344
  assign n2326 = n1715 ? 1'b1 : n2310;
  // cpu:344
  assign n2328 = n1715 ? 1'b0 : n2312;
  // cpu:344
  assign n2329 = n1715 ? opsecond : n2313;
  // cpu:342
  assign n2330 = n1713 ? flagovf : n2314;
  // cpu:342
  assign n2331 = n1713 ? flagdez : n2315;
  // cpu:342
  assign n2332 = n1713 ? flagirq : n2316;
  // cpu:342
  assign n2333 = n1713 ? flagcar : n2317;
  // cpu:342
  assign n2335 = n1713 ? 5'b01000 : n2319;
  // cpu:342
  assign n2337 = n1713 ? 6'b101010 : n2321;
  // cpu:342
  assign n2339 = n1713 ? 3'b011 : n2323;
  // cpu:342
  assign n2341 = n1713 ? 8'b00000000 : n2324;
  // cpu:342
  assign n2343 = n1713 ? 1'b0 : n2326;
  // cpu:342
  assign n2345 = n1713 ? 1'b1 : n2328;
  // cpu:342
  assign n2346 = n1713 ? opsecond : n2329;
  // cpu:341
  assign n2347 = n1711 ? flagovf : n2330;
  // cpu:341
  assign n2348 = n1711 ? flagdez : n2331;
  // cpu:341
  assign n2349 = n1711 ? flagirq : n2332;
  // cpu:341
  assign n2350 = n1711 ? flagcar : n2333;
  // cpu:341
  assign n2352 = n1711 ? 5'b00011 : n2335;
  // cpu:341
  assign n2354 = n1711 ? 6'b101010 : n2337;
  // cpu:341
  assign n2356 = n1711 ? 3'b010 : n2339;
  // cpu:341
  assign n2358 = n1711 ? 8'b00000000 : n2341;
  // cpu:341
  assign n2360 = n1711 ? 1'b0 : n2343;
  // cpu:341
  assign n2362 = n1711 ? 1'b1 : n2345;
  // cpu:341
  assign n2363 = n1711 ? opsecond : n2346;
  // cpu:340
  assign n2364 = n1709 ? flagovf : n2347;
  // cpu:340
  assign n2365 = n1709 ? flagdez : n2348;
  // cpu:340
  assign n2366 = n1709 ? flagirq : n2349;
  // cpu:340
  assign n2367 = n1709 ? flagcar : n2350;
  // cpu:340
  assign n2369 = n1709 ? 5'b00111 : n2352;
  // cpu:340
  assign n2371 = n1709 ? 6'b101010 : n2354;
  // cpu:340
  assign n2373 = n1709 ? 3'b011 : n2356;
  // cpu:340
  assign n2375 = n1709 ? 8'b00000000 : n2358;
  // cpu:340
  assign n2377 = n1709 ? 1'b0 : n2360;
  // cpu:340
  assign n2379 = n1709 ? 1'b1 : n2362;
  // cpu:340
  assign n2380 = n1709 ? opsecond : n2363;
  // cpu:339
  assign n2381 = n1707 ? flagovf : n2364;
  // cpu:339
  assign n2382 = n1707 ? flagdez : n2365;
  // cpu:339
  assign n2383 = n1707 ? flagirq : n2366;
  // cpu:339
  assign n2384 = n1707 ? flagcar : n2367;
  // cpu:339
  assign n2386 = n1707 ? 5'b00001 : n2369;
  // cpu:339
  assign n2388 = n1707 ? 6'b101010 : n2371;
  // cpu:339
  assign n2390 = n1707 ? 3'b010 : n2373;
  // cpu:339
  assign n2392 = n1707 ? 8'b00000000 : n2375;
  // cpu:339
  assign n2394 = n1707 ? 1'b0 : n2377;
  // cpu:339
  assign n2396 = n1707 ? 1'b1 : n2379;
  // cpu:339
  assign n2397 = n1707 ? opsecond : n2380;
  // cpu:337
  assign n2398 = n1705 ? flagovf : n2381;
  // cpu:337
  assign n2399 = n1705 ? flagdez : n2382;
  // cpu:337
  assign n2400 = n1705 ? flagirq : n2383;
  // cpu:337
  assign n2401 = n1705 ? flagcar : n2384;
  // cpu:337
  assign n2403 = n1705 ? 5'b00111 : n2386;
  // cpu:337
  assign n2405 = n1705 ? 6'b001001 : n2388;
  // cpu:337
  assign n2407 = n1705 ? 3'b011 : n2390;
  // cpu:337
  assign n2408 = n1705 ? op8 : n2392;
  // cpu:337
  assign n2410 = n1705 ? 1'b0 : n2394;
  // cpu:337
  assign n2412 = n1705 ? 1'b0 : n2396;
  // cpu:337
  assign n2413 = n1705 ? opsecond : n2397;
  // cpu:336
  assign n2414 = n1703 ? flagovf : n2398;
  // cpu:336
  assign n2415 = n1703 ? flagdez : n2399;
  // cpu:336
  assign n2416 = n1703 ? flagirq : n2400;
  // cpu:336
  assign n2417 = n1703 ? flagcar : n2401;
  // cpu:336
  assign n2419 = n1703 ? 5'b00001 : n2403;
  // cpu:336
  assign n2421 = n1703 ? 6'b001001 : n2405;
  // cpu:336
  assign n2423 = n1703 ? 3'b010 : n2407;
  // cpu:336
  assign n2424 = n1703 ? op8 : n2408;
  // cpu:336
  assign n2426 = n1703 ? 1'b0 : n2410;
  // cpu:336
  assign n2428 = n1703 ? 1'b0 : n2412;
  // cpu:336
  assign n2429 = n1703 ? opsecond : n2413;
  // cpu:334
  assign n2430 = n1701 ? flagovf : n2414;
  // cpu:334
  assign n2431 = n1701 ? flagdez : n2415;
  // cpu:334
  assign n2432 = n1701 ? flagirq : n2416;
  // cpu:334
  assign n2433 = n1701 ? flagcar : n2417;
  // cpu:334
  assign n2435 = n1701 ? 5'b00111 : n2419;
  // cpu:334
  assign n2437 = n1701 ? 6'b001000 : n2421;
  // cpu:334
  assign n2439 = n1701 ? 3'b011 : n2423;
  // cpu:334
  assign n2440 = n1701 ? op8 : n2424;
  // cpu:334
  assign n2442 = n1701 ? 1'b0 : n2426;
  // cpu:334
  assign n2444 = n1701 ? 1'b0 : n2428;
  // cpu:334
  assign n2445 = n1701 ? opsecond : n2429;
  // cpu:333
  assign n2446 = n1699 ? flagovf : n2430;
  // cpu:333
  assign n2447 = n1699 ? flagdez : n2431;
  // cpu:333
  assign n2448 = n1699 ? flagirq : n2432;
  // cpu:333
  assign n2449 = n1699 ? flagcar : n2433;
  // cpu:333
  assign n2451 = n1699 ? 5'b00001 : n2435;
  // cpu:333
  assign n2453 = n1699 ? 6'b001000 : n2437;
  // cpu:333
  assign n2455 = n1699 ? 3'b010 : n2439;
  // cpu:333
  assign n2456 = n1699 ? op8 : n2440;
  // cpu:333
  assign n2458 = n1699 ? 1'b0 : n2442;
  // cpu:333
  assign n2460 = n1699 ? 1'b0 : n2444;
  // cpu:333
  assign n2461 = n1699 ? opsecond : n2445;
  // cpu:331
  assign n2462 = n1697 ? flagovf : n2446;
  // cpu:331
  assign n2463 = n1697 ? flagdez : n2447;
  // cpu:331
  assign n2464 = n1697 ? flagirq : n2448;
  // cpu:331
  assign n2465 = n1697 ? flagcar : n2449;
  // cpu:331
  assign n2467 = n1697 ? 5'b01000 : n2451;
  // cpu:331
  assign n2469 = n1697 ? 6'b000110 : n2453;
  // cpu:331
  assign n2471 = n1697 ? 3'b011 : n2455;
  // cpu:331
  assign n2472 = n1697 ? op8 : n2456;
  // cpu:331
  assign n2474 = n1697 ? 1'b0 : n2458;
  // cpu:331
  assign n2476 = n1697 ? 1'b0 : n2460;
  // cpu:331
  assign n2477 = n1697 ? opsecond : n2461;
  // cpu:330
  assign n2478 = n1695 ? flagovf : n2462;
  // cpu:330
  assign n2479 = n1695 ? flagdez : n2463;
  // cpu:330
  assign n2480 = n1695 ? flagirq : n2464;
  // cpu:330
  assign n2481 = n1695 ? flagcar : n2465;
  // cpu:330
  assign n2483 = n1695 ? 5'b00011 : n2467;
  // cpu:330
  assign n2485 = n1695 ? 6'b000110 : n2469;
  // cpu:330
  assign n2487 = n1695 ? 3'b010 : n2471;
  // cpu:330
  assign n2488 = n1695 ? op8 : n2472;
  // cpu:330
  assign n2490 = n1695 ? 1'b0 : n2474;
  // cpu:330
  assign n2492 = n1695 ? 1'b0 : n2476;
  // cpu:330
  assign n2493 = n1695 ? opsecond : n2477;
  // cpu:329
  assign n2494 = n1693 ? flagovf : n2478;
  // cpu:329
  assign n2495 = n1693 ? flagdez : n2479;
  // cpu:329
  assign n2496 = n1693 ? flagirq : n2480;
  // cpu:329
  assign n2497 = n1693 ? flagcar : n2481;
  // cpu:329
  assign n2499 = n1693 ? 5'b00000 : n2483;
  // cpu:329
  assign n2501 = n1693 ? 6'b000110 : n2485;
  // cpu:329
  assign n2503 = n1693 ? 3'b001 : n2487;
  // cpu:329
  assign n2504 = n1693 ? op8 : n2488;
  // cpu:329
  assign n2506 = n1693 ? 1'b0 : n2490;
  // cpu:329
  assign n2508 = n1693 ? 1'b0 : n2492;
  // cpu:329
  assign n2509 = n1693 ? opsecond : n2493;
  // cpu:327
  assign n2510 = n1691 ? flagovf : n2494;
  // cpu:327
  assign n2511 = n1691 ? flagdez : n2495;
  // cpu:327
  assign n2512 = n1691 ? flagirq : n2496;
  // cpu:327
  assign n2513 = n1691 ? flagcar : n2497;
  // cpu:327
  assign n2515 = n1691 ? 5'b01011 : n2499;
  // cpu:327
  assign n2517 = n1691 ? 6'b000101 : n2501;
  // cpu:327
  assign n2519 = n1691 ? 3'b100 : n2503;
  // cpu:327
  assign n2520 = n1691 ? op8 : n2504;
  // cpu:327
  assign n2522 = n1691 ? 1'b0 : n2506;
  // cpu:327
  assign n2524 = n1691 ? 1'b0 : n2508;
  // cpu:327
  assign n2525 = n1691 ? opsecond : n2509;
  // cpu:325
  assign n2526 = n1689 ? flagovf : n2510;
  // cpu:325
  assign n2527 = n1689 ? flagdez : n2511;
  // cpu:325
  assign n2528 = n1689 ? flagirq : n2512;
  // cpu:325
  assign n2529 = n1689 ? flagcar : n2513;
  // cpu:325
  assign n2531 = n1689 ? 5'b00101 : n2515;
  // cpu:325
  assign n2533 = n1689 ? 6'b000100 : n2517;
  // cpu:325
  assign n2535 = n1689 ? 3'b100 : n2519;
  // cpu:325
  assign n2536 = n1689 ? op8 : n2520;
  // cpu:325
  assign n2538 = n1689 ? 1'b0 : n2522;
  // cpu:325
  assign n2540 = n1689 ? 1'b0 : n2524;
  // cpu:325
  assign n2541 = n1689 ? opsecond : n2525;
  // cpu:324
  assign n2542 = n1687 ? flagovf : n2526;
  // cpu:324
  assign n2543 = n1687 ? flagdez : n2527;
  // cpu:324
  assign n2544 = n1687 ? flagirq : n2528;
  // cpu:324
  assign n2545 = n1687 ? flagcar : n2529;
  // cpu:324
  assign n2547 = n1687 ? 5'b00101 : n2531;
  // cpu:324
  assign n2549 = n1687 ? 6'b100110 : n2533;
  // cpu:324
  assign n2551 = n1687 ? 3'b100 : n2535;
  // cpu:324
  assign n2552 = n1687 ? op8 : n2536;
  // cpu:324
  assign n2554 = n1687 ? 1'b0 : n2538;
  // cpu:324
  assign n2556 = n1687 ? 1'b0 : n2540;
  // cpu:324
  assign n2557 = n1687 ? rega : n2541;
  // cpu:323
  assign n2558 = n1685 ? flagovf : n2542;
  // cpu:323
  assign n2559 = n1685 ? flagdez : n2543;
  // cpu:323
  assign n2560 = n1685 ? flagirq : n2544;
  // cpu:323
  assign n2561 = n1685 ? flagcar : n2545;
  // cpu:323
  assign n2563 = n1685 ? 5'b00101 : n2547;
  // cpu:323
  assign n2565 = n1685 ? 6'b000011 : n2549;
  // cpu:323
  assign n2567 = n1685 ? 3'b100 : n2551;
  // cpu:323
  assign n2568 = n1685 ? op8 : n2552;
  // cpu:323
  assign n2570 = n1685 ? 1'b0 : n2554;
  // cpu:323
  assign n2572 = n1685 ? 1'b0 : n2556;
  // cpu:323
  assign n2573 = n1685 ? opsecond : n2557;
  // cpu:322
  assign n2574 = n1683 ? flagovf : n2558;
  // cpu:322
  assign n2575 = n1683 ? flagdez : n2559;
  // cpu:322
  assign n2576 = n1683 ? flagirq : n2560;
  // cpu:322
  assign n2577 = n1683 ? flagcar : n2561;
  // cpu:322
  assign n2579 = n1683 ? 5'b00101 : n2563;
  // cpu:322
  assign n2581 = n1683 ? 6'b000010 : n2565;
  // cpu:322
  assign n2583 = n1683 ? 3'b100 : n2567;
  // cpu:322
  assign n2584 = n1683 ? rega : n2568;
  // cpu:322
  assign n2586 = n1683 ? 1'b0 : n2570;
  // cpu:322
  assign n2588 = n1683 ? 1'b1 : n2572;
  // cpu:322
  assign n2589 = n1683 ? opsecond : n2573;
  // cpu:321
  assign n2590 = n1681 ? flagovf : n2574;
  // cpu:321
  assign n2591 = n1681 ? flagdez : n2575;
  // cpu:321
  assign n2592 = n1681 ? flagirq : n2576;
  // cpu:321
  assign n2593 = n1681 ? flagcar : n2577;
  // cpu:321
  assign n2595 = n1681 ? 5'b00101 : n2579;
  // cpu:321
  assign n2597 = n1681 ? 6'b000001 : n2581;
  // cpu:321
  assign n2599 = n1681 ? 3'b100 : n2583;
  // cpu:321
  assign n2600 = n1681 ? op8 : n2584;
  // cpu:321
  assign n2602 = n1681 ? 1'b0 : n2586;
  // cpu:321
  assign n2604 = n1681 ? 1'b0 : n2588;
  // cpu:321
  assign n2605 = n1681 ? opsecond : n2589;
  // cpu:320
  assign n2606 = n1679 ? flagovf : n2590;
  // cpu:320
  assign n2607 = n1679 ? flagdez : n2591;
  // cpu:320
  assign n2608 = n1679 ? flagirq : n2592;
  // cpu:320
  assign n2609 = n1679 ? flagcar : n2593;
  // cpu:320
  assign n2611 = n1679 ? 5'b00101 : n2595;
  // cpu:320
  assign n2613 = n1679 ? 6'b000000 : n2597;
  // cpu:320
  assign n2615 = n1679 ? 3'b100 : n2599;
  // cpu:320
  assign n2616 = n1679 ? op8 : n2600;
  // cpu:320
  assign n2618 = n1679 ? 1'b0 : n2602;
  // cpu:320
  assign n2620 = n1679 ? 1'b0 : n2604;
  // cpu:320
  assign n2621 = n1679 ? opsecond : n2605;
  // cpu:319
  assign n2622 = n1677 ? flagovf : n2606;
  // cpu:319
  assign n2623 = n1677 ? flagdez : n2607;
  // cpu:319
  assign n2624 = n1677 ? flagirq : n2608;
  // cpu:319
  assign n2625 = n1677 ? flagcar : n2609;
  // cpu:319
  assign n2627 = n1677 ? 5'b00101 : n2611;
  // cpu:319
  assign n2629 = n1677 ? 6'b000111 : n2613;
  // cpu:319
  assign n2631 = n1677 ? 3'b100 : n2615;
  // cpu:319
  assign n2632 = n1677 ? op8 : n2616;
  // cpu:319
  assign n2634 = n1677 ? 1'b0 : n2618;
  // cpu:319
  assign n2636 = n1677 ? 1'b0 : n2620;
  // cpu:319
  assign n2637 = n1677 ? opsecond : n2621;
  // cpu:318
  assign n2638 = n1675 ? flagovf : n2622;
  // cpu:318
  assign n2639 = n1675 ? flagdez : n2623;
  // cpu:318
  assign n2640 = n1675 ? flagirq : n2624;
  // cpu:318
  assign n2641 = n1675 ? flagcar : n2625;
  // cpu:318
  assign n2643 = n1675 ? 5'b00101 : n2627;
  // cpu:318
  assign n2645 = n1675 ? 6'b100001 : n2629;
  // cpu:318
  assign n2647 = n1675 ? 3'b100 : n2631;
  // cpu:318
  assign n2648 = n1675 ? op8 : n2632;
  // cpu:318
  assign n2650 = n1675 ? 1'b0 : n2634;
  // cpu:318
  assign n2652 = n1675 ? 1'b0 : n2636;
  // cpu:318
  assign n2653 = n1675 ? opsecond : n2637;
  // cpu:315
  assign n2654 = n1673 ? flagovf : n2638;
  // cpu:315
  assign n2655 = n1673 ? flagdez : n2639;
  // cpu:315
  assign n2656 = n1673 ? flagirq : n2640;
  // cpu:315
  assign n2657 = n1673 ? flagcar : n2641;
  // cpu:315
  assign n2659 = n1673 ? 5'b10000 : n2643;
  // cpu:315
  assign n2661 = n1673 ? 6'b100000 : n2645;
  // cpu:315
  assign n2663 = n1673 ? 3'b010 : n2647;
  // cpu:315
  assign n2664 = n1673 ? op8 : n2648;
  // cpu:315
  assign n2666 = n1673 ? 1'b0 : n2650;
  // cpu:315
  assign n2668 = n1673 ? 1'b0 : n2652;
  // cpu:315
  assign n2669 = n1673 ? opsecond : n2653;
  // cpu:314
  assign n2670 = n1671 ? flagovf : n2654;
  // cpu:314
  assign n2671 = n1671 ? flagdez : n2655;
  // cpu:314
  assign n2672 = n1671 ? flagirq : n2656;
  // cpu:314
  assign n2673 = n1671 ? flagcar : n2657;
  // cpu:314
  assign n2675 = n1671 ? 5'b01110 : n2659;
  // cpu:314
  assign n2677 = n1671 ? 6'b011111 : n2661;
  // cpu:314
  assign n2679 = n1671 ? 3'b001 : n2663;
  // cpu:314
  assign n2680 = n1671 ? op8 : n2664;
  // cpu:314
  assign n2682 = n1671 ? 1'b0 : n2666;
  // cpu:314
  assign n2684 = n1671 ? 1'b0 : n2668;
  // cpu:314
  assign n2685 = n1671 ? opsecond : n2669;
  // cpu:313
  assign n2686 = n1669 ? flagovf : n2670;
  // cpu:313
  assign n2687 = n1669 ? flagdez : n2671;
  // cpu:313
  assign n2688 = n1669 ? flagirq : n2672;
  // cpu:313
  assign n2689 = n1669 ? flagcar : n2673;
  // cpu:313
  assign n2691 = n1669 ? 5'b00111 : n2675;
  // cpu:313
  assign n2693 = n1669 ? 6'b010111 : n2677;
  // cpu:313
  assign n2695 = n1669 ? 3'b011 : n2679;
  // cpu:313
  assign n2696 = n1669 ? op8 : n2680;
  // cpu:313
  assign n2698 = n1669 ? 1'b0 : n2682;
  // cpu:313
  assign n2700 = n1669 ? 1'b0 : n2684;
  // cpu:313
  assign n2701 = n1669 ? opsecond : n2685;
  // cpu:312
  assign n2702 = n1665 ? flagovf : n2686;
  // cpu:312
  assign n2703 = n1665 ? flagdez : n2687;
  // cpu:312
  assign n2704 = n1665 ? flagirq : n2688;
  // cpu:312
  assign n2705 = n1665 ? flagcar : n2689;
  // cpu:312
  assign n2707 = n1665 ? 5'b01111 : n2691;
  // cpu:312
  assign n2710 = n1665 ? 6'b100010 : n2693;
  // cpu:312
  assign n2713 = n1665 ? 3'b010 : n2695;
  // cpu:312
  assign n2715 = n1665 ? op8 : n2696;
  // cpu:312
  assign n2717 = n1665 ? n1667 : 16'b0000000000000000;
  // cpu:312
  assign n2720 = n1665 ? 1'b0 : n2698;
  // cpu:312
  assign n2723 = n1665 ? 1'b0 : n2700;
  // cpu:312
  assign n2725 = n1665 ? opsecond : n2701;
  // cpu:294
  assign n2726 = bus_done ? n2702 : flagovf;
  // cpu:294
  assign n2727 = bus_done ? n2703 : flagdez;
  // cpu:294
  assign n2728 = bus_done ? n2704 : flagirq;
  // cpu:294
  assign n2729 = bus_done ? n2705 : flagcar;
  // cpu:294
  assign n2730 = bus_done ? n2707 : addressmode;
  // cpu:294
  assign n2731 = bus_done ? n2710 : opcode;
  // cpu:294
  assign n2733 = bus_done ? 3'b010 : state;
  // cpu:294
  assign n2734 = bus_done ? n2713 : instructionstep;
  // cpu:294
  assign n2735 = bus_done ? n2715 : op8;
  // cpu:294
  assign n2736 = bus_done ? n2717 : op16;
  // cpu:294
  assign n2737 = bus_done ? n2720 : branchtaken;
  // cpu:294
  assign n2738 = bus_done ? n2723 : isstore;
  // cpu:294
  assign n2739 = bus_done ? n2725 : opsecond;
  // cpu:294
  assign n2740 = bus_done ? bus_dataread : opcodebyte_last;
  // cpu:293
  assign n2746 = state == 3'b001;
  // cpu:513
  assign n2747 = {29'b0, instructionstep};  // uext
  // cpu:513
  assign n2749 = $signed(n2747) > $signed(32'b00000000000000000000000000000000);
  // cpu:525
  assign n2750 = {29'b0, instructionstep};  // uext
  // cpu:525
  assign n2752 = n2750 == 32'b00000000000000000000000000000001;
  // cpu:525
  assign n2754 = pc + 16'b0000000000000001;
  // cpu:525
  assign n2755 = n2752 ? n2754 : pc;
  // cpu:524
  assign n2757 = addressmode == 5'b00000;
  // cpu:528
  assign n2758 = {29'b0, instructionstep};  // uext
  // cpu:528
  assign n2760 = n2758 == 32'b00000000000000000000000000000011;
  // cpu:528
  assign n2762 = pc + 16'b0000000000000001;
  // cpu:528
  assign n2763 = n2760 ? n2762 : pc;
  // cpu:529
  assign n2764 = {29'b0, instructionstep};  // uext
  // cpu:529
  assign n2766 = n2764 == 32'b00000000000000000000000000000010;
  // cpu:529
  assign n2768 = pc + 16'b0000000000000001;
  // cpu:529
  assign n2769 = n2766 ? n2768 : n2763;
  // cpu:530
  assign n2770 = {29'b0, instructionstep};  // uext
  // cpu:530
  assign n2772 = n2770 == 32'b00000000000000000000000000000001;
  // cpu:533
  assign n2774 = addressmode == 5'b01000;
  // cpu:533
  assign n2775 = {8'b0, regx};  // uext
  // cpu:533
  assign n2776 = op16 + n2775;
  // cpu:533
  assign n2777 = {8'b0, regx};  // uext
  // cpu:533
  assign n2778 = op16 + n2777;
  // cpu:533
  assign n2779 = n2774 ? n2776 : op16;
  // cpu:533
  assign n2780 = n2774 ? n2778 : op16;
  // cpu:534
  assign n2782 = addressmode == 5'b01001;
  // cpu:534
  assign n2783 = {8'b0, regy};  // uext
  // cpu:534
  assign n2784 = op16 + n2783;
  // cpu:534
  assign n2785 = {8'b0, regy};  // uext
  // cpu:534
  assign n2786 = op16 + n2785;
  // cpu:534
  assign n2787 = n2782 ? n2784 : n2779;
  // cpu:534
  assign n2788 = n2782 ? n2786 : n2780;
  // cpu:535
  assign n2791 = isstore ? 1'b0 : 1'b1;
  // cpu:530
  assign n2793 = n2800 ? 6'b100111 : opcode;
  // cpu:535
  assign n2796 = isstore ? 3'b100 : 3'b011;
  // cpu:530
  assign n2798 = n2772 ? n2791 : 1'b1;
  // cpu:530
  assign n2799 = n2772 ? n2787 : pc;
  // cpu:530
  assign n2800 = isstore & n2772;
  // cpu:530
  assign n2802 = n2772 ? n2796 : 3'b011;
  // cpu:530
  assign n2803 = n2772 ? n2788 : addrlast;
  // cpu:527
  assign n2805 = addressmode == 5'b00111;
  // cpu:527
  assign n2807 = addressmode == 5'b01000;
  // cpu:527
  assign n2808 = n2805 | n2807;
  // cpu:527
  assign n2810 = addressmode == 5'b01001;
  // cpu:527
  assign n2811 = n2808 | n2810;
  // cpu:539
  assign n2812 = {29'b0, instructionstep};  // uext
  // cpu:539
  assign n2814 = n2812 == 32'b00000000000000000000000000000100;
  // cpu:539
  assign n2816 = pc + 16'b0000000000000001;
  // cpu:539
  assign n2817 = n2814 ? n2816 : pc;
  // cpu:540
  assign n2818 = {29'b0, instructionstep};  // uext
  // cpu:540
  assign n2820 = n2818 == 32'b00000000000000000000000000000011;
  // cpu:540
  assign n2822 = pc + 16'b0000000000000001;
  // cpu:540
  assign n2823 = n2820 ? n2822 : n2817;
  // cpu:541
  assign n2824 = {29'b0, instructionstep};  // uext
  // cpu:541
  assign n2826 = n2824 == 32'b00000000000000000000000000000010;
  // cpu:541
  assign n2827 = n2826 ? addrjmp : pc;
  // cpu:542
  assign n2828 = {29'b0, instructionstep};  // uext
  // cpu:542
  assign n2830 = n2828 == 32'b00000000000000000000000000000001;
  // cpu:542
  assign n2832 = addrjmp + 16'b0000000000000001;
  // cpu:542
  assign n2833 = n2830 ? n2832 : n2827;
  // cpu:538
  assign n2835 = addressmode == 5'b01010;
  // cpu:538
  assign n2837 = addressmode == 5'b01011;
  // cpu:538
  assign n2838 = n2835 | n2837;
  // cpu:545
  assign n2840 = regs + 8'b00000001;
  // cpu:546
  assign n2842 = regs + 8'b00000001;
  // cpu:546
  assign n2843 = {8'b0, n2842};  // uext
  // cpu:546
  assign n2845 = n2843 + 16'b0000000100000000;
  // cpu:544
  assign n2847 = addressmode == 5'b01110;
  // cpu:549
  assign n2848 = {29'b0, instructionstep};  // uext
  // cpu:549
  assign n2850 = n2848 == 32'b00000000000000000000000000000010;
  // cpu:549
  assign n2852 = regs + 8'b00000001;
  // cpu:549
  assign n2854 = regs + 8'b00000001;
  // cpu:549
  assign n2855 = {8'b0, n2854};  // uext
  // cpu:549
  assign n2857 = n2855 + 16'b0000000100000000;
  // cpu:549
  assign n2858 = n2850 ? n2857 : pc;
  // cpu:549
  assign n2859 = n2850 ? n2852 : regs;
  // cpu:550
  assign n2860 = {29'b0, instructionstep};  // uext
  // cpu:550
  assign n2862 = n2860 == 32'b00000000000000000000000000000001;
  // cpu:550
  assign n2864 = regs + 8'b00000001;
  // cpu:550
  assign n2866 = regs + 8'b00000001;
  // cpu:550
  assign n2867 = {8'b0, n2866};  // uext
  // cpu:550
  assign n2869 = n2867 + 16'b0000000100000000;
  // cpu:550
  assign n2870 = n2862 ? n2869 : n2858;
  // cpu:550
  assign n2871 = n2862 ? n2864 : n2859;
  // cpu:548
  assign n2873 = addressmode == 5'b10000;
  // cpu:553
  assign n2874 = {8'b0, regs};  // uext
  // cpu:553
  assign n2876 = n2874 + 16'b0000000100000000;
  // cpu:555
  assign n2878 = regs - 8'b00000001;
  // cpu:552
  assign n2880 = addressmode == 5'b01101;
  // cpu:559
  assign n2881 = {8'b0, regs};  // uext
  // cpu:559
  assign n2883 = n2881 + 16'b0000000100000000;
  // cpu:559
  assign n2885 = regs - 8'b00000001;
  // cpu:560
  assign n2886 = {29'b0, instructionstep};  // uext
  // cpu:560
  assign n2888 = n2886 == 32'b00000000000000000000000000000010;
  // cpu:560
  assign n2889 = op16[15:8];
  // cpu:560
  assign n2890 = n2888 ? n2889 : op8;
  // cpu:561
  assign n2891 = {29'b0, instructionstep};  // uext
  // cpu:561
  assign n2893 = n2891 == 32'b00000000000000000000000000000001;
  // cpu:561
  assign n2894 = op16[7:0];
  // cpu:561
  assign n2895 = n2893 ? n2894 : n2890;
  // cpu:558
  assign n2897 = addressmode == 5'b01111;
  // cpu:564
  assign n2898 = {29'b0, instructionstep};  // uext
  // cpu:564
  assign n2900 = n2898 == 32'b00000000000000000000000000000010;
  // cpu:564
  assign n2902 = pc + 16'b0000000000000001;
  // cpu:564
  assign n2903 = n2900 ? n2902 : pc;
  // cpu:565
  assign n2904 = {29'b0, instructionstep};  // uext
  // cpu:565
  assign n2906 = n2904 == 32'b00000000000000000000000000000001;
  // cpu:566
  assign n2907 = {8'b0, addrzp};  // uext
  // cpu:567
  assign n2908 = {8'b0, addrzp};  // uext
  // cpu:568
  assign n2910 = addressmode == 5'b00011;
  // cpu:568
  assign n2911 = addrzp + regx;
  // cpu:568
  assign n2912 = {8'b0, n2911};  // uext
  // cpu:568
  assign n2913 = addrzp + regx;
  // cpu:568
  assign n2914 = {8'b0, n2913};  // uext
  // cpu:568
  assign n2915 = n2910 ? n2912 : n2908;
  // cpu:568
  assign n2916 = n2910 ? n2914 : n2907;
  // cpu:569
  assign n2918 = addressmode == 5'b00100;
  // cpu:569
  assign n2919 = addrzp + regy;
  // cpu:569
  assign n2920 = {8'b0, n2919};  // uext
  // cpu:569
  assign n2921 = addrzp + regy;
  // cpu:569
  assign n2922 = {8'b0, n2921};  // uext
  // cpu:569
  assign n2923 = n2918 ? n2920 : n2915;
  // cpu:569
  assign n2924 = n2918 ? n2922 : n2916;
  // cpu:570
  assign n2927 = isstore ? 1'b0 : 1'b1;
  // cpu:565
  assign n2929 = n2936 ? 6'b100111 : opcode;
  // cpu:570
  assign n2932 = isstore ? 3'b100 : 3'b011;
  // cpu:565
  assign n2934 = n2906 ? n2927 : 1'b1;
  // cpu:565
  assign n2935 = n2906 ? n2923 : pc;
  // cpu:565
  assign n2936 = isstore & n2906;
  // cpu:565
  assign n2938 = n2906 ? n2932 : 3'b011;
  // cpu:565
  assign n2939 = n2906 ? n2924 : addrlast;
  // cpu:563
  assign n2941 = addressmode == 5'b00001;
  // cpu:563
  assign n2943 = addressmode == 5'b00011;
  // cpu:563
  assign n2944 = n2941 | n2943;
  // cpu:563
  assign n2946 = addressmode == 5'b00100;
  // cpu:563
  assign n2947 = n2944 | n2946;
  // cpu:574
  assign n2948 = {29'b0, instructionstep};  // uext
  // cpu:574
  assign n2950 = n2948 == 32'b00000000000000000000000000000100;
  // cpu:574
  assign n2952 = pc + 16'b0000000000000001;
  // cpu:574
  assign n2953 = n2950 ? n2952 : pc;
  // cpu:575
  assign n2954 = {29'b0, instructionstep};  // uext
  // cpu:575
  assign n2956 = n2954 == 32'b00000000000000000000000000000011;
  // cpu:575
  assign n2957 = {8'b0, addrzp};  // uext
  // cpu:575
  assign n2958 = n2956 ? n2957 : pc;
  // cpu:576
  assign n2959 = {29'b0, instructionstep};  // uext
  // cpu:576
  assign n2961 = n2959 == 32'b00000000000000000000000000000010;
  // cpu:576
  assign n2962 = {8'b0, addrzp};  // uext
  // cpu:576
  assign n2964 = n2962 + 16'b0000000000000001;
  // cpu:576
  assign n2965 = n2961 ? n2964 : n2958;
  // cpu:577
  assign n2966 = {29'b0, instructionstep};  // uext
  // cpu:577
  assign n2968 = n2966 == 32'b00000000000000000000000000000001;
  // cpu:578
  assign n2971 = isstore ? 1'b0 : 1'b1;
  // cpu:577
  assign n2973 = n2980 ? 6'b100111 : opcode;
  // cpu:578
  assign n2976 = isstore ? 3'b100 : 3'b011;
  // cpu:577
  assign n2978 = n2968 ? n2971 : 1'b1;
  // cpu:577
  assign n2979 = n2968 ? op16 : n2965;
  // cpu:577
  assign n2980 = isstore & n2968;
  // cpu:577
  assign n2982 = n2968 ? n2976 : 3'b011;
  // cpu:577
  assign n2983 = n2968 ? op16 : addrlast;
  // cpu:573
  assign n2985 = addressmode == 5'b00010;
  // cpu:573
  assign n2987 = addressmode == 5'b00101;
  // cpu:573
  assign n2988 = n2985 | n2987;
  // cpu:584
  assign n2989 = {29'b0, instructionstep};  // uext
  // cpu:584
  assign n2991 = n2989 == 32'b00000000000000000000000000000100;
  // cpu:584
  assign n2993 = pc + 16'b0000000000000001;
  // cpu:584
  assign n2994 = n2991 ? n2993 : pc;
  // cpu:585
  assign n2995 = {29'b0, instructionstep};  // uext
  // cpu:585
  assign n2997 = n2995 == 32'b00000000000000000000000000000011;
  // cpu:585
  assign n2998 = {8'b0, addrzp};  // uext
  // cpu:585
  assign n2999 = n2997 ? n2998 : pc;
  // cpu:586
  assign n3000 = {29'b0, instructionstep};  // uext
  // cpu:586
  assign n3002 = n3000 == 32'b00000000000000000000000000000010;
  // cpu:586
  assign n3003 = {8'b0, addrzp};  // uext
  // cpu:586
  assign n3005 = n3003 + 16'b0000000000000001;
  // cpu:586
  assign n3006 = n3002 ? n3005 : n2999;
  // cpu:587
  assign n3007 = {29'b0, instructionstep};  // uext
  // cpu:587
  assign n3009 = n3007 == 32'b00000000000000000000000000000001;
  // cpu:588
  assign n3010 = {8'b0, regy};  // uext
  // cpu:588
  assign n3011 = op16 + n3010;
  // cpu:589
  assign n3012 = {8'b0, regy};  // uext
  // cpu:589
  assign n3013 = op16 + n3012;
  // cpu:590
  assign n3016 = isstore ? 1'b0 : 1'b1;
  // cpu:587
  assign n3018 = n3025 ? 6'b100111 : opcode;
  // cpu:590
  assign n3021 = isstore ? 3'b100 : 3'b011;
  // cpu:587
  assign n3023 = n3009 ? n3016 : 1'b1;
  // cpu:587
  assign n3024 = n3009 ? n3013 : n3006;
  // cpu:587
  assign n3025 = isstore & n3009;
  // cpu:587
  assign n3027 = n3009 ? n3021 : 3'b011;
  // cpu:587
  assign n3028 = n3009 ? n3011 : addrlast;
  // cpu:583
  assign n3030 = addressmode == 5'b00110;
  // cpu:593
  assign n3032 = addressmode == 5'b10001;
  // cpu:593
  assign n3034 = addressmode == 5'b01100;
  // cpu:593
  assign n3035 = n3032 | n3034;
  // cpu:522
  assign n3036 = {n3035, n3030, n2988, n2947, n2897, n2880, n2873, n2847, n2838, n2811, n2757};
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3041 = 1'b1;
      11'b01000000000: n3041 = n3023;
      11'b00100000000: n3041 = n2978;
      11'b00010000000: n3041 = n2934;
      11'b00001000000: n3041 = 1'b0;
      11'b00000100000: n3041 = 1'b0;
      11'b00000010000: n3041 = 1'b1;
      11'b00000001000: n3041 = 1'b1;
      11'b00000000100: n3041 = 1'b1;
      11'b00000000010: n3041 = n2798;
      11'b00000000001: n3041 = 1'b1;
      default: n3041 = 1'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3044 = pc;
      11'b01000000000: n3044 = n3024;
      11'b00100000000: n3044 = n2979;
      11'b00010000000: n3044 = n2935;
      11'b00001000000: n3044 = n2883;
      11'b00000100000: n3044 = n2876;
      11'b00000010000: n3044 = n2870;
      11'b00000001000: n3044 = n2845;
      11'b00000000100: n3044 = n2833;
      11'b00000000010: n3044 = n2799;
      11'b00000000001: n3044 = pc;
      default: n3044 = 16'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3046 = op8;
      11'b01000000000: n3046 = op8;
      11'b00100000000: n3046 = op8;
      11'b00010000000: n3046 = op8;
      11'b00001000000: n3046 = n2895;
      11'b00000100000: n3046 = op8;
      11'b00000010000: n3046 = op8;
      11'b00000001000: n3046 = op8;
      11'b00000000100: n3046 = op8;
      11'b00000000010: n3046 = op8;
      11'b00000000001: n3046 = op8;
      default: n3046 = 8'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3048 = pc;
      11'b01000000000: n3048 = n2994;
      11'b00100000000: n3048 = n2953;
      11'b00010000000: n3048 = n2903;
      11'b00001000000: n3048 = pc;
      11'b00000100000: n3048 = pc;
      11'b00000010000: n3048 = pc;
      11'b00000001000: n3048 = pc;
      11'b00000000100: n3048 = n2823;
      11'b00000000010: n3048 = n2769;
      11'b00000000001: n3048 = n2755;
      default: n3048 = 16'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3050 = regs;
      11'b01000000000: n3050 = regs;
      11'b00100000000: n3050 = regs;
      11'b00010000000: n3050 = regs;
      11'b00001000000: n3050 = n2885;
      11'b00000100000: n3050 = n2878;
      11'b00000010000: n3050 = n2871;
      11'b00000001000: n3050 = n2840;
      11'b00000000100: n3050 = regs;
      11'b00000000010: n3050 = regs;
      11'b00000000001: n3050 = regs;
      default: n3050 = 8'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3052 = opcode;
      11'b01000000000: n3052 = n3018;
      11'b00100000000: n3052 = n2973;
      11'b00010000000: n3052 = n2929;
      11'b00001000000: n3052 = opcode;
      11'b00000100000: n3052 = opcode;
      11'b00000010000: n3052 = opcode;
      11'b00000001000: n3052 = opcode;
      11'b00000000100: n3052 = opcode;
      11'b00000000010: n3052 = n2793;
      11'b00000000001: n3052 = opcode;
      default: n3052 = 6'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3057 = 3'b011;
      11'b01000000000: n3057 = n3027;
      11'b00100000000: n3057 = n2982;
      11'b00010000000: n3057 = n2938;
      11'b00001000000: n3057 = 3'b100;
      11'b00000100000: n3057 = 3'b100;
      11'b00000010000: n3057 = 3'b011;
      11'b00000001000: n3057 = 3'b011;
      11'b00000000100: n3057 = 3'b011;
      11'b00000000010: n3057 = n2802;
      11'b00000000001: n3057 = 3'b011;
      default: n3057 = 3'bX;
    endcase
  // cpu:522
  always @*
    case (n3036)
      11'b10000000000: n3060 = addrlast;
      11'b01000000000: n3060 = n3028;
      11'b00100000000: n3060 = n2983;
      11'b00010000000: n3060 = n2939;
      11'b00001000000: n3060 = addrlast;
      11'b00000100000: n3060 = addrlast;
      11'b00000010000: n3060 = addrlast;
      11'b00000001000: n3060 = addrlast;
      11'b00000000100: n3060 = addrlast;
      11'b00000000010: n3060 = n2803;
      11'b00000000001: n3060 = addrlast;
      default: n3060 = 16'bX;
    endcase
  // cpu:611
  assign n3062 = opcode == 6'b000011;
  // cpu:612
  assign n3064 = opcode == 6'b001010;
  // cpu:613
  assign n3066 = opcode == 6'b001011;
  // cpu:614
  assign n3068 = opcode == 6'b100100;
  // cpu:616
  assign n3069 = op8[7];
  // cpu:617
  assign n3070 = op8[6];
  // cpu:618
  assign n3071 = op8[4];
  // cpu:619
  assign n3072 = op8[3];
  // cpu:620
  assign n3073 = op8[2];
  // cpu:621
  assign n3074 = op8[1];
  // cpu:622
  assign n3075 = op8[0];
  // cpu:615
  assign n3077 = opcode == 6'b100101;
  // cpu:625
  assign n3078 = rega | op8;
  // cpu:625
  assign n3080 = opcode == 6'b100001;
  // cpu:626
  assign n3081 = rega & op8;
  // cpu:626
  assign n3083 = opcode == 6'b000111;
  // cpu:627
  assign n3084 = rega ^ op8;
  // cpu:627
  assign n3086 = opcode == 6'b000000;
  // cpu:630
  assign n3087 = op8[7];
  // cpu:631
  assign n3088 = op8[6:0];
  // cpu:631
  assign n3090 = {n3088, 1'b0};
  // cpu:634
  assign n3092 = addressmode == 5'b01100;
  // cpu:634
  assign n3093 = n3092 ? n3090 : rega;
  // cpu:634
  assign n3096 = n3092 ? 1'b0 : 1'b1;
  // cpu:629
  assign n3098 = opcode == 6'b011000;
  // cpu:637
  assign n3099 = op8[7];
  // cpu:638
  assign n3100 = op8[6:0];
  // cpu:638
  assign n3101 = {n3100, flagcar};
  // cpu:641
  assign n3103 = addressmode == 5'b01100;
  // cpu:641
  assign n3104 = n3103 ? n3101 : rega;
  // cpu:641
  assign n3107 = n3103 ? 1'b0 : 1'b1;
  // cpu:636
  assign n3109 = opcode == 6'b011001;
  // cpu:644
  assign n3110 = op8[0];
  // cpu:645
  assign n3111 = op8[7:1];
  // cpu:645
  assign n3113 = {1'b0, n3111};
  // cpu:648
  assign n3115 = addressmode == 5'b01100;
  // cpu:648
  assign n3116 = n3115 ? n3113 : rega;
  // cpu:648
  assign n3119 = n3115 ? 1'b0 : 1'b1;
  // cpu:643
  assign n3121 = opcode == 6'b011010;
  // cpu:651
  assign n3122 = op8[0];
  // cpu:652
  assign n3123 = op8[7:1];
  // cpu:652
  assign n3124 = {flagcar, n3123};
  // cpu:655
  assign n3126 = addressmode == 5'b01100;
  // cpu:655
  assign n3127 = n3126 ? n3124 : rega;
  // cpu:655
  assign n3130 = n3126 ? 1'b0 : 1'b1;
  // cpu:650
  assign n3132 = opcode == 6'b011011;
  // cpu:659
  assign n3134 = op8 - 8'b00000001;
  // cpu:658
  assign n3136 = opcode == 6'b011101;
  // cpu:665
  assign n3138 = op8 + 8'b00000001;
  // cpu:664
  assign n3140 = opcode == 6'b011110;
  // cpu:671
  assign n3141 = op8 & rega;
  // cpu:671
  assign n3143 = n3141 == 8'b00000000;
  // cpu:671
  assign n3146 = n3143 ? 1'b1 : 1'b0;
  // cpu:672
  assign n3147 = op8 | rega;
  // cpu:670
  assign n3149 = opcode == 6'b001000;
  // cpu:677
  assign n3150 = op8 & rega;
  // cpu:677
  assign n3152 = n3150 == 8'b00000000;
  // cpu:677
  assign n3155 = n3152 ? 1'b1 : 1'b0;
  // cpu:678
  assign n3156 = ~rega;
  // cpu:678
  assign n3157 = op8 & n3156;
  // cpu:676
  assign n3159 = opcode == 6'b001001;
  // cpu:684
  assign n3160 = rega[3:0];
  // cpu:684
  assign n3161 = {1'b0, n3160};  // uext
  // cpu:684
  assign n3162 = op8[3:0];
  // cpu:684
  assign n3163 = {1'b0, n3162};  // uext
  // cpu:684
  assign n3164 = n3161 + n3163;
  // cpu:685
  assign n3166 = n3164 + 5'b00001;
  // cpu:685
  assign n3167 = flagcar ? n3166 : n3164;
  // cpu:686
  assign n3168 = rega[7:4];
  // cpu:686
  assign n3169 = {1'b0, n3168};  // uext
  // cpu:686
  assign n3170 = op8[7:4];
  // cpu:686
  assign n3171 = {1'b0, n3170};  // uext
  // cpu:686
  assign n3172 = n3169 + n3171;
  // cpu:687
  assign n3174 = $unsigned(n3167) > $unsigned(5'b01001);
  // cpu:688
  assign n3176 = n3172 + 5'b00001;
  // cpu:689
  assign n3178 = n3167 + 5'b00110;
  // cpu:687
  assign n3179 = n3174 ? n3176 : n3172;
  // cpu:687
  assign n3180 = n3174 ? n3178 : n3167;
  // cpu:691
  assign n3181 = rega[7];
  // cpu:691
  assign n3182 = op8[7];
  // cpu:691
  assign n3183 = n3181 ^ n3182;
  // cpu:691
  assign n3184 = ~n3183;
  // cpu:691
  assign n3185 = rega[7];
  // cpu:691
  assign n3186 = n3179[3];
  // cpu:691
  assign n3187 = n3185 ^ n3186;
  // cpu:691
  assign n3188 = n3184 & n3187;
  // cpu:691
  assign n3191 = n3188 ? 1'b1 : 1'b0;
  // cpu:692
  assign n3193 = $unsigned(n3179) > $unsigned(5'b01001);
  // cpu:692
  assign n3195 = n3179 + 5'b00110;
  // cpu:692
  assign n3196 = n3193 ? n3195 : n3179;
  // cpu:693
  assign n3197 = n3196[4];
  // cpu:694
  assign n3198 = n3196[3:0];
  // cpu:694
  assign n3199 = n3180[3:0];
  // cpu:694
  assign n3200 = {n3198, n3199};
  // cpu:697
  assign n3201 = {1'b0, rega};  // uext
  // cpu:697
  assign n3202 = {1'b0, op8};  // uext
  // cpu:697
  assign n3203 = n3201 + n3202;
  // cpu:698
  assign n3205 = n3203 + 9'b000000001;
  // cpu:698
  assign n3206 = flagcar ? n3205 : n3203;
  // cpu:699
  assign n3207 = rega[7];
  // cpu:699
  assign n3208 = op8[7];
  // cpu:699
  assign n3209 = n3207 ^ n3208;
  // cpu:699
  assign n3210 = ~n3209;
  // cpu:699
  assign n3211 = rega[7];
  // cpu:699
  assign n3212 = n3206[7];
  // cpu:699
  assign n3213 = n3211 ^ n3212;
  // cpu:699
  assign n3214 = n3210 & n3213;
  // cpu:699
  assign n3217 = n3214 ? 1'b1 : 1'b0;
  // cpu:700
  assign n3218 = n3206[8];
  // cpu:701
  assign n3219 = n3206[7:0];
  // cpu:702
  assign n3220 = n3206[7:0];
  // cpu:683
  assign n3221 = flagdez ? n3200 : n3219;
  // cpu:683
  assign n3222 = flagdez ? n3191 : n3217;
  // cpu:683
  assign n3223 = flagdez ? n3197 : n3218;
  // cpu:683
  assign n3224 = flagdez ? n3200 : n3220;
  // cpu:682
  assign n3229 = opcode == 6'b000001;
  // cpu:708
  assign n3230 = {1'b0, rega};  // uext
  // cpu:708
  assign n3231 = {1'b0, op8};  // uext
  // cpu:708
  assign n3232 = n3230 - n3231;
  // cpu:709
  assign n3233 = ~flagcar;
  // cpu:709
  assign n3235 = n3232 - 9'b000000001;
  // cpu:709
  assign n3236 = n3233 ? n3235 : n3232;
  // cpu:710
  assign n3237 = rega[3:0];
  // cpu:710
  assign n3238 = {1'b0, n3237};  // uext
  // cpu:710
  assign n3239 = op8[3:0];
  // cpu:710
  assign n3240 = {1'b0, n3239};  // uext
  // cpu:710
  assign n3241 = n3238 - n3240;
  // cpu:711
  assign n3242 = ~flagcar;
  // cpu:711
  assign n3244 = n3241 - 5'b00001;
  // cpu:711
  assign n3245 = n3242 ? n3244 : n3241;
  // cpu:712
  assign n3246 = rega[7:4];
  // cpu:712
  assign n3247 = {1'b0, n3246};  // uext
  // cpu:712
  assign n3248 = op8[7:4];
  // cpu:712
  assign n3249 = {1'b0, n3248};  // uext
  // cpu:712
  assign n3250 = n3247 - n3249;
  // cpu:713
  assign n3251 = rega[7];
  // cpu:713
  assign n3252 = op8[7];
  // cpu:713
  assign n3253 = n3251 ^ n3252;
  // cpu:713
  assign n3254 = rega[7];
  // cpu:713
  assign n3255 = n3236[7];
  // cpu:713
  assign n3256 = n3254 ^ n3255;
  // cpu:713
  assign n3257 = n3253 & n3256;
  // cpu:713
  assign n3260 = n3257 ? 1'b1 : 1'b0;
  // cpu:714
  assign n3261 = n3245[4];
  // cpu:714
  assign n3263 = n3245 - 5'b00110;
  // cpu:714
  assign n3264 = n3261 ? n3263 : n3245;
  // cpu:715
  assign n3265 = n3264[4];
  // cpu:715
  assign n3267 = n3250 - 5'b00001;
  // cpu:715
  assign n3268 = n3265 ? n3267 : n3250;
  // cpu:716
  assign n3269 = n3268[4];
  // cpu:716
  assign n3271 = n3268 - 5'b00110;
  // cpu:716
  assign n3272 = n3269 ? n3271 : n3268;
  // cpu:717
  assign n3273 = n3236[8];
  // cpu:717
  assign n3274 = ~n3273;
  // cpu:718
  assign n3275 = n3272[3:0];
  // cpu:718
  assign n3276 = n3264[3:0];
  // cpu:718
  assign n3277 = {n3275, n3276};
  // cpu:721
  assign n3278 = {1'b0, rega};  // uext
  // cpu:721
  assign n3279 = {1'b0, op8};  // uext
  // cpu:721
  assign n3280 = n3278 - n3279;
  // cpu:722
  assign n3281 = ~flagcar;
  // cpu:722
  assign n3283 = n3280 - 9'b000000001;
  // cpu:722
  assign n3284 = n3281 ? n3283 : n3280;
  // cpu:723
  assign n3285 = rega[7];
  // cpu:723
  assign n3286 = op8[7];
  // cpu:723
  assign n3287 = n3285 ^ n3286;
  // cpu:723
  assign n3288 = rega[7];
  // cpu:723
  assign n3289 = n3284[7];
  // cpu:723
  assign n3290 = n3288 ^ n3289;
  // cpu:723
  assign n3291 = n3287 & n3290;
  // cpu:723
  assign n3294 = n3291 ? 1'b1 : 1'b0;
  // cpu:724
  assign n3295 = n3284[8];
  // cpu:724
  assign n3296 = ~n3295;
  // cpu:725
  assign n3297 = n3284[7:0];
  // cpu:726
  assign n3298 = n3284[7:0];
  // cpu:707
  assign n3299 = flagdez ? n3277 : n3297;
  // cpu:707
  assign n3300 = flagdez ? n3260 : n3294;
  // cpu:707
  assign n3301 = flagdez ? n3274 : n3296;
  // cpu:707
  assign n3302 = flagdez ? n3277 : n3298;
  // cpu:706
  assign n3307 = opcode == 6'b000100;
  // cpu:731
  assign n3309 = opcodebyte_last != 8'b10001001;
  // cpu:732
  assign n3310 = op8[7];
  // cpu:733
  assign n3311 = op8[6];
  // cpu:731
  assign n3312 = n3309 ? n3310 : flagneg;
  // cpu:731
  assign n3313 = n3309 ? n3311 : flagovf;
  // cpu:735
  assign n3314 = rega & op8;
  // cpu:735
  assign n3316 = n3314 == 8'b00000000;
  // cpu:735
  assign n3319 = n3316 ? 1'b1 : 1'b0;
  // cpu:730
  assign n3321 = opcode == 6'b000110;
  // cpu:738
  assign n3322 = $unsigned(opsecond) >= $unsigned(op8);
  // cpu:738
  assign n3325 = n3322 ? 1'b1 : 1'b0;
  // cpu:739
  assign n3326 = opsecond - op8;
  // cpu:737
  assign n3328 = opcode == 6'b100110;
  // cpu:745
  assign n3329 = {{8{op8[7]}}, op8}; // sext
  // cpu:745
  assign n3330 = pc + n3329;
  // cpu:744
  assign n3331 = branchtaken ? n3330 : pc;
  // cpu:743
  assign n3333 = opcode == 6'b100011;
  // cpu:748
  assign n3335 = opcode == 6'b000101;
  // cpu:753
  assign n3337 = pc - 16'b0000000000000001;
  // cpu:751
  assign n3339 = opcode == 6'b010111;
  // cpu:761
  assign n3340 = op8[7];
  // cpu:762
  assign n3341 = op8[6];
  // cpu:763
  assign n3342 = op8[4];
  // cpu:764
  assign n3343 = op8[3];
  // cpu:765
  assign n3344 = op8[2];
  // cpu:766
  assign n3345 = op8[1];
  // cpu:767
  assign n3346 = op8[0];
  // cpu:773
  assign n3347 = op8[4];
  // cpu:773
  assign n3348 = ~n3347;
  // cpu:773
  assign n3351 = n3348 ? 1'b1 : 1'b0;
  // cpu:760
  assign n3353 = opcode == 6'b011111;
  // cpu:778
  assign n3355 = op16 + 16'b0000000000000001;
  // cpu:777
  assign n3357 = opcode == 6'b100000;
  // cpu:788
  assign n3359 = regp | 8'b00010000;
  // cpu:780
  assign n3361 = opcode == 6'b100010;
  // cpu:790
  assign n3363 = opcode == 6'b100111;
  // cpu:799
  assign n3365 = regp & 8'b11101111;
  // cpu:793
  assign n3367 = opcode == 6'b101000;
  // cpu:803
  assign n3369 = opcode == 6'b101001;
  // cpu:608
  assign n3370 = {n3369, n3367, n3363, n3361, n3357, n3353, n3339, n3335, n3333, n3328, n3321, n3307, n3229, n3159, n3149, n3140, n3136, n3132, n3121, n3109, n3098, n3086, n3083, n3080, n3077, n3068, n3066, n3064, n3062};
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3372 = 1'b0;
      29'b01000000000000000000000000000: n3372 = 1'b0;
      29'b00100000000000000000000000000: n3372 = 1'b0;
      29'b00010000000000000000000000000: n3372 = 1'b0;
      29'b00001000000000000000000000000: n3372 = 1'b0;
      29'b00000100000000000000000000000: n3372 = n3351;
      29'b00000010000000000000000000000: n3372 = 1'b0;
      29'b00000001000000000000000000000: n3372 = 1'b0;
      29'b00000000100000000000000000000: n3372 = 1'b0;
      29'b00000000010000000000000000000: n3372 = 1'b0;
      29'b00000000001000000000000000000: n3372 = 1'b0;
      29'b00000000000100000000000000000: n3372 = 1'b0;
      29'b00000000000010000000000000000: n3372 = 1'b0;
      29'b00000000000001000000000000000: n3372 = 1'b0;
      29'b00000000000000100000000000000: n3372 = 1'b0;
      29'b00000000000000010000000000000: n3372 = 1'b0;
      29'b00000000000000001000000000000: n3372 = 1'b0;
      29'b00000000000000000100000000000: n3372 = 1'b0;
      29'b00000000000000000010000000000: n3372 = 1'b0;
      29'b00000000000000000001000000000: n3372 = 1'b0;
      29'b00000000000000000000100000000: n3372 = 1'b0;
      29'b00000000000000000000010000000: n3372 = 1'b0;
      29'b00000000000000000000001000000: n3372 = 1'b0;
      29'b00000000000000000000000100000: n3372 = 1'b0;
      29'b00000000000000000000000010000: n3372 = 1'b0;
      29'b00000000000000000000000001000: n3372 = 1'b0;
      29'b00000000000000000000000000100: n3372 = 1'b0;
      29'b00000000000000000000000000010: n3372 = 1'b0;
      29'b00000000000000000000000000001: n3372 = 1'b0;
      default: n3372 = 1'b0;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3379 = 1'b0;
      29'b01000000000000000000000000000: n3379 = 1'b0;
      29'b00100000000000000000000000000: n3379 = 1'b1;
      29'b00010000000000000000000000000: n3379 = 1'b0;
      29'b00001000000000000000000000000: n3379 = 1'b1;
      29'b00000100000000000000000000000: n3379 = 1'b0;
      29'b00000010000000000000000000000: n3379 = 1'b0;
      29'b00000001000000000000000000000: n3379 = 1'b1;
      29'b00000000100000000000000000000: n3379 = 1'b1;
      29'b00000000010000000000000000000: n3379 = 1'b1;
      29'b00000000001000000000000000000: n3379 = 1'b1;
      29'b00000000000100000000000000000: n3379 = 1'b1;
      29'b00000000000010000000000000000: n3379 = 1'b1;
      29'b00000000000001000000000000000: n3379 = 1'b1;
      29'b00000000000000100000000000000: n3379 = 1'b1;
      29'b00000000000000010000000000000: n3379 = 1'b1;
      29'b00000000000000001000000000000: n3379 = 1'b1;
      29'b00000000000000000100000000000: n3379 = 1'b1;
      29'b00000000000000000010000000000: n3379 = 1'b1;
      29'b00000000000000000001000000000: n3379 = 1'b1;
      29'b00000000000000000000100000000: n3379 = 1'b1;
      29'b00000000000000000000010000000: n3379 = 1'b1;
      29'b00000000000000000000001000000: n3379 = 1'b1;
      29'b00000000000000000000000100000: n3379 = 1'b1;
      29'b00000000000000000000000010000: n3379 = 1'b1;
      29'b00000000000000000000000001000: n3379 = 1'b1;
      29'b00000000000000000000000000100: n3379 = 1'b1;
      29'b00000000000000000000000000010: n3379 = 1'b1;
      29'b00000000000000000000000000001: n3379 = 1'b1;
      default: n3379 = 1'b1;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3382 = 16'b1111111111111110;
      29'b01000000000000000000000000000: n3382 = pc;
      29'b00100000000000000000000000000: n3382 = pc;
      29'b00010000000000000000000000000: n3382 = pc;
      29'b00001000000000000000000000000: n3382 = n3355;
      29'b00000100000000000000000000000: n3382 = pc;
      29'b00000010000000000000000000000: n3382 = op16;
      29'b00000001000000000000000000000: n3382 = op16;
      29'b00000000100000000000000000000: n3382 = n3331;
      29'b00000000010000000000000000000: n3382 = pc;
      29'b00000000001000000000000000000: n3382 = pc;
      29'b00000000000100000000000000000: n3382 = pc;
      29'b00000000000010000000000000000: n3382 = pc;
      29'b00000000000001000000000000000: n3382 = pc;
      29'b00000000000000100000000000000: n3382 = pc;
      29'b00000000000000010000000000000: n3382 = pc;
      29'b00000000000000001000000000000: n3382 = pc;
      29'b00000000000000000100000000000: n3382 = pc;
      29'b00000000000000000010000000000: n3382 = pc;
      29'b00000000000000000001000000000: n3382 = pc;
      29'b00000000000000000000100000000: n3382 = pc;
      29'b00000000000000000000010000000: n3382 = pc;
      29'b00000000000000000000001000000: n3382 = pc;
      29'b00000000000000000000000100000: n3382 = pc;
      29'b00000000000000000000000010000: n3382 = pc;
      29'b00000000000000000000000001000: n3382 = pc;
      29'b00000000000000000000000000100: n3382 = pc;
      29'b00000000000000000000000000010: n3382 = pc;
      29'b00000000000000000000000000001: n3382 = pc;
      default: n3382 = pc;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3383 = rega;
      29'b01000000000000000000000000000: n3383 = rega;
      29'b00100000000000000000000000000: n3383 = rega;
      29'b00010000000000000000000000000: n3383 = rega;
      29'b00001000000000000000000000000: n3383 = rega;
      29'b00000100000000000000000000000: n3383 = rega;
      29'b00000010000000000000000000000: n3383 = rega;
      29'b00000001000000000000000000000: n3383 = rega;
      29'b00000000100000000000000000000: n3383 = rega;
      29'b00000000010000000000000000000: n3383 = rega;
      29'b00000000001000000000000000000: n3383 = rega;
      29'b00000000000100000000000000000: n3383 = n3299;
      29'b00000000000010000000000000000: n3383 = n3221;
      29'b00000000000001000000000000000: n3383 = rega;
      29'b00000000000000100000000000000: n3383 = rega;
      29'b00000000000000010000000000000: n3383 = rega;
      29'b00000000000000001000000000000: n3383 = rega;
      29'b00000000000000000100000000000: n3383 = n3127;
      29'b00000000000000000010000000000: n3383 = n3116;
      29'b00000000000000000001000000000: n3383 = n3104;
      29'b00000000000000000000100000000: n3383 = n3093;
      29'b00000000000000000000010000000: n3383 = n3084;
      29'b00000000000000000000001000000: n3383 = n3081;
      29'b00000000000000000000000100000: n3383 = n3078;
      29'b00000000000000000000000010000: n3383 = rega;
      29'b00000000000000000000000001000: n3383 = rega;
      29'b00000000000000000000000000100: n3383 = rega;
      29'b00000000000000000000000000010: n3383 = rega;
      29'b00000000000000000000000000001: n3383 = op8;
      default: n3383 = rega;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3384 = regx;
      29'b01000000000000000000000000000: n3384 = regx;
      29'b00100000000000000000000000000: n3384 = regx;
      29'b00010000000000000000000000000: n3384 = regx;
      29'b00001000000000000000000000000: n3384 = regx;
      29'b00000100000000000000000000000: n3384 = regx;
      29'b00000010000000000000000000000: n3384 = regx;
      29'b00000001000000000000000000000: n3384 = regx;
      29'b00000000100000000000000000000: n3384 = regx;
      29'b00000000010000000000000000000: n3384 = regx;
      29'b00000000001000000000000000000: n3384 = regx;
      29'b00000000000100000000000000000: n3384 = regx;
      29'b00000000000010000000000000000: n3384 = regx;
      29'b00000000000001000000000000000: n3384 = regx;
      29'b00000000000000100000000000000: n3384 = regx;
      29'b00000000000000010000000000000: n3384 = regx;
      29'b00000000000000001000000000000: n3384 = regx;
      29'b00000000000000000100000000000: n3384 = regx;
      29'b00000000000000000010000000000: n3384 = regx;
      29'b00000000000000000001000000000: n3384 = regx;
      29'b00000000000000000000100000000: n3384 = regx;
      29'b00000000000000000000010000000: n3384 = regx;
      29'b00000000000000000000001000000: n3384 = regx;
      29'b00000000000000000000000100000: n3384 = regx;
      29'b00000000000000000000000010000: n3384 = regx;
      29'b00000000000000000000000001000: n3384 = regx;
      29'b00000000000000000000000000100: n3384 = op8;
      29'b00000000000000000000000000010: n3384 = regx;
      29'b00000000000000000000000000001: n3384 = regx;
      default: n3384 = regx;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3385 = regy;
      29'b01000000000000000000000000000: n3385 = regy;
      29'b00100000000000000000000000000: n3385 = regy;
      29'b00010000000000000000000000000: n3385 = regy;
      29'b00001000000000000000000000000: n3385 = regy;
      29'b00000100000000000000000000000: n3385 = regy;
      29'b00000010000000000000000000000: n3385 = regy;
      29'b00000001000000000000000000000: n3385 = regy;
      29'b00000000100000000000000000000: n3385 = regy;
      29'b00000000010000000000000000000: n3385 = regy;
      29'b00000000001000000000000000000: n3385 = regy;
      29'b00000000000100000000000000000: n3385 = regy;
      29'b00000000000010000000000000000: n3385 = regy;
      29'b00000000000001000000000000000: n3385 = regy;
      29'b00000000000000100000000000000: n3385 = regy;
      29'b00000000000000010000000000000: n3385 = regy;
      29'b00000000000000001000000000000: n3385 = regy;
      29'b00000000000000000100000000000: n3385 = regy;
      29'b00000000000000000010000000000: n3385 = regy;
      29'b00000000000000000001000000000: n3385 = regy;
      29'b00000000000000000000100000000: n3385 = regy;
      29'b00000000000000000000010000000: n3385 = regy;
      29'b00000000000000000000001000000: n3385 = regy;
      29'b00000000000000000000000100000: n3385 = regy;
      29'b00000000000000000000000010000: n3385 = regy;
      29'b00000000000000000000000001000: n3385 = regy;
      29'b00000000000000000000000000100: n3385 = regy;
      29'b00000000000000000000000000010: n3385 = op8;
      29'b00000000000000000000000000001: n3385 = regy;
      default: n3385 = regy;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3386 = regs;
      29'b01000000000000000000000000000: n3386 = regs;
      29'b00100000000000000000000000000: n3386 = regs;
      29'b00010000000000000000000000000: n3386 = regs;
      29'b00001000000000000000000000000: n3386 = regs;
      29'b00000100000000000000000000000: n3386 = regs;
      29'b00000010000000000000000000000: n3386 = regs;
      29'b00000001000000000000000000000: n3386 = regs;
      29'b00000000100000000000000000000: n3386 = regs;
      29'b00000000010000000000000000000: n3386 = regs;
      29'b00000000001000000000000000000: n3386 = regs;
      29'b00000000000100000000000000000: n3386 = regs;
      29'b00000000000010000000000000000: n3386 = regs;
      29'b00000000000001000000000000000: n3386 = regs;
      29'b00000000000000100000000000000: n3386 = regs;
      29'b00000000000000010000000000000: n3386 = regs;
      29'b00000000000000001000000000000: n3386 = regs;
      29'b00000000000000000100000000000: n3386 = regs;
      29'b00000000000000000010000000000: n3386 = regs;
      29'b00000000000000000001000000000: n3386 = regs;
      29'b00000000000000000000100000000: n3386 = regs;
      29'b00000000000000000000010000000: n3386 = regs;
      29'b00000000000000000000001000000: n3386 = regs;
      29'b00000000000000000000000100000: n3386 = regs;
      29'b00000000000000000000000010000: n3386 = regs;
      29'b00000000000000000000000001000: n3386 = op8;
      29'b00000000000000000000000000100: n3386 = regs;
      29'b00000000000000000000000000010: n3386 = regs;
      29'b00000000000000000000000000001: n3386 = regs;
      default: n3386 = regs;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3387 = flagneg;
      29'b01000000000000000000000000000: n3387 = flagneg;
      29'b00100000000000000000000000000: n3387 = flagneg;
      29'b00010000000000000000000000000: n3387 = flagneg;
      29'b00001000000000000000000000000: n3387 = flagneg;
      29'b00000100000000000000000000000: n3387 = n3340;
      29'b00000010000000000000000000000: n3387 = flagneg;
      29'b00000001000000000000000000000: n3387 = flagneg;
      29'b00000000100000000000000000000: n3387 = flagneg;
      29'b00000000010000000000000000000: n3387 = flagneg;
      29'b00000000001000000000000000000: n3387 = n3312;
      29'b00000000000100000000000000000: n3387 = flagneg;
      29'b00000000000010000000000000000: n3387 = flagneg;
      29'b00000000000001000000000000000: n3387 = flagneg;
      29'b00000000000000100000000000000: n3387 = flagneg;
      29'b00000000000000010000000000000: n3387 = flagneg;
      29'b00000000000000001000000000000: n3387 = flagneg;
      29'b00000000000000000100000000000: n3387 = flagneg;
      29'b00000000000000000010000000000: n3387 = flagneg;
      29'b00000000000000000001000000000: n3387 = flagneg;
      29'b00000000000000000000100000000: n3387 = flagneg;
      29'b00000000000000000000010000000: n3387 = flagneg;
      29'b00000000000000000000001000000: n3387 = flagneg;
      29'b00000000000000000000000100000: n3387 = flagneg;
      29'b00000000000000000000000010000: n3387 = n3069;
      29'b00000000000000000000000001000: n3387 = flagneg;
      29'b00000000000000000000000000100: n3387 = flagneg;
      29'b00000000000000000000000000010: n3387 = flagneg;
      29'b00000000000000000000000000001: n3387 = flagneg;
      default: n3387 = flagneg;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3388 = flagovf;
      29'b01000000000000000000000000000: n3388 = flagovf;
      29'b00100000000000000000000000000: n3388 = flagovf;
      29'b00010000000000000000000000000: n3388 = flagovf;
      29'b00001000000000000000000000000: n3388 = flagovf;
      29'b00000100000000000000000000000: n3388 = n3341;
      29'b00000010000000000000000000000: n3388 = flagovf;
      29'b00000001000000000000000000000: n3388 = flagovf;
      29'b00000000100000000000000000000: n3388 = flagovf;
      29'b00000000010000000000000000000: n3388 = flagovf;
      29'b00000000001000000000000000000: n3388 = n3313;
      29'b00000000000100000000000000000: n3388 = n3300;
      29'b00000000000010000000000000000: n3388 = n3222;
      29'b00000000000001000000000000000: n3388 = flagovf;
      29'b00000000000000100000000000000: n3388 = flagovf;
      29'b00000000000000010000000000000: n3388 = flagovf;
      29'b00000000000000001000000000000: n3388 = flagovf;
      29'b00000000000000000100000000000: n3388 = flagovf;
      29'b00000000000000000010000000000: n3388 = flagovf;
      29'b00000000000000000001000000000: n3388 = flagovf;
      29'b00000000000000000000100000000: n3388 = flagovf;
      29'b00000000000000000000010000000: n3388 = flagovf;
      29'b00000000000000000000001000000: n3388 = flagovf;
      29'b00000000000000000000000100000: n3388 = flagovf;
      29'b00000000000000000000000010000: n3388 = n3070;
      29'b00000000000000000000000001000: n3388 = flagovf;
      29'b00000000000000000000000000100: n3388 = flagovf;
      29'b00000000000000000000000000010: n3388 = flagovf;
      29'b00000000000000000000000000001: n3388 = flagovf;
      default: n3388 = flagovf;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3389 = flagbrk;
      29'b01000000000000000000000000000: n3389 = flagbrk;
      29'b00100000000000000000000000000: n3389 = flagbrk;
      29'b00010000000000000000000000000: n3389 = flagbrk;
      29'b00001000000000000000000000000: n3389 = flagbrk;
      29'b00000100000000000000000000000: n3389 = n3342;
      29'b00000010000000000000000000000: n3389 = flagbrk;
      29'b00000001000000000000000000000: n3389 = flagbrk;
      29'b00000000100000000000000000000: n3389 = flagbrk;
      29'b00000000010000000000000000000: n3389 = flagbrk;
      29'b00000000001000000000000000000: n3389 = flagbrk;
      29'b00000000000100000000000000000: n3389 = flagbrk;
      29'b00000000000010000000000000000: n3389 = flagbrk;
      29'b00000000000001000000000000000: n3389 = flagbrk;
      29'b00000000000000100000000000000: n3389 = flagbrk;
      29'b00000000000000010000000000000: n3389 = flagbrk;
      29'b00000000000000001000000000000: n3389 = flagbrk;
      29'b00000000000000000100000000000: n3389 = flagbrk;
      29'b00000000000000000010000000000: n3389 = flagbrk;
      29'b00000000000000000001000000000: n3389 = flagbrk;
      29'b00000000000000000000100000000: n3389 = flagbrk;
      29'b00000000000000000000010000000: n3389 = flagbrk;
      29'b00000000000000000000001000000: n3389 = flagbrk;
      29'b00000000000000000000000100000: n3389 = flagbrk;
      29'b00000000000000000000000010000: n3389 = n3071;
      29'b00000000000000000000000001000: n3389 = flagbrk;
      29'b00000000000000000000000000100: n3389 = flagbrk;
      29'b00000000000000000000000000010: n3389 = flagbrk;
      29'b00000000000000000000000000001: n3389 = flagbrk;
      default: n3389 = flagbrk;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3392 = flagdez;
      29'b01000000000000000000000000000: n3392 = 1'b0;
      29'b00100000000000000000000000000: n3392 = flagdez;
      29'b00010000000000000000000000000: n3392 = 1'b0;
      29'b00001000000000000000000000000: n3392 = flagdez;
      29'b00000100000000000000000000000: n3392 = n3343;
      29'b00000010000000000000000000000: n3392 = flagdez;
      29'b00000001000000000000000000000: n3392 = flagdez;
      29'b00000000100000000000000000000: n3392 = flagdez;
      29'b00000000010000000000000000000: n3392 = flagdez;
      29'b00000000001000000000000000000: n3392 = flagdez;
      29'b00000000000100000000000000000: n3392 = flagdez;
      29'b00000000000010000000000000000: n3392 = flagdez;
      29'b00000000000001000000000000000: n3392 = flagdez;
      29'b00000000000000100000000000000: n3392 = flagdez;
      29'b00000000000000010000000000000: n3392 = flagdez;
      29'b00000000000000001000000000000: n3392 = flagdez;
      29'b00000000000000000100000000000: n3392 = flagdez;
      29'b00000000000000000010000000000: n3392 = flagdez;
      29'b00000000000000000001000000000: n3392 = flagdez;
      29'b00000000000000000000100000000: n3392 = flagdez;
      29'b00000000000000000000010000000: n3392 = flagdez;
      29'b00000000000000000000001000000: n3392 = flagdez;
      29'b00000000000000000000000100000: n3392 = flagdez;
      29'b00000000000000000000000010000: n3392 = n3072;
      29'b00000000000000000000000001000: n3392 = flagdez;
      29'b00000000000000000000000000100: n3392 = flagdez;
      29'b00000000000000000000000000010: n3392 = flagdez;
      29'b00000000000000000000000000001: n3392 = flagdez;
      default: n3392 = flagdez;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3395 = flagirq;
      29'b01000000000000000000000000000: n3395 = 1'b1;
      29'b00100000000000000000000000000: n3395 = flagirq;
      29'b00010000000000000000000000000: n3395 = 1'b1;
      29'b00001000000000000000000000000: n3395 = flagirq;
      29'b00000100000000000000000000000: n3395 = n3344;
      29'b00000010000000000000000000000: n3395 = flagirq;
      29'b00000001000000000000000000000: n3395 = flagirq;
      29'b00000000100000000000000000000: n3395 = flagirq;
      29'b00000000010000000000000000000: n3395 = flagirq;
      29'b00000000001000000000000000000: n3395 = flagirq;
      29'b00000000000100000000000000000: n3395 = flagirq;
      29'b00000000000010000000000000000: n3395 = flagirq;
      29'b00000000000001000000000000000: n3395 = flagirq;
      29'b00000000000000100000000000000: n3395 = flagirq;
      29'b00000000000000010000000000000: n3395 = flagirq;
      29'b00000000000000001000000000000: n3395 = flagirq;
      29'b00000000000000000100000000000: n3395 = flagirq;
      29'b00000000000000000010000000000: n3395 = flagirq;
      29'b00000000000000000001000000000: n3395 = flagirq;
      29'b00000000000000000000100000000: n3395 = flagirq;
      29'b00000000000000000000010000000: n3395 = flagirq;
      29'b00000000000000000000001000000: n3395 = flagirq;
      29'b00000000000000000000000100000: n3395 = flagirq;
      29'b00000000000000000000000010000: n3395 = n3073;
      29'b00000000000000000000000001000: n3395 = flagirq;
      29'b00000000000000000000000000100: n3395 = flagirq;
      29'b00000000000000000000000000010: n3395 = flagirq;
      29'b00000000000000000000000000001: n3395 = flagirq;
      default: n3395 = flagirq;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3396 = flagzer;
      29'b01000000000000000000000000000: n3396 = flagzer;
      29'b00100000000000000000000000000: n3396 = flagzer;
      29'b00010000000000000000000000000: n3396 = flagzer;
      29'b00001000000000000000000000000: n3396 = flagzer;
      29'b00000100000000000000000000000: n3396 = n3345;
      29'b00000010000000000000000000000: n3396 = flagzer;
      29'b00000001000000000000000000000: n3396 = flagzer;
      29'b00000000100000000000000000000: n3396 = flagzer;
      29'b00000000010000000000000000000: n3396 = flagzer;
      29'b00000000001000000000000000000: n3396 = n3319;
      29'b00000000000100000000000000000: n3396 = flagzer;
      29'b00000000000010000000000000000: n3396 = flagzer;
      29'b00000000000001000000000000000: n3396 = n3155;
      29'b00000000000000100000000000000: n3396 = n3146;
      29'b00000000000000010000000000000: n3396 = flagzer;
      29'b00000000000000001000000000000: n3396 = flagzer;
      29'b00000000000000000100000000000: n3396 = flagzer;
      29'b00000000000000000010000000000: n3396 = flagzer;
      29'b00000000000000000001000000000: n3396 = flagzer;
      29'b00000000000000000000100000000: n3396 = flagzer;
      29'b00000000000000000000010000000: n3396 = flagzer;
      29'b00000000000000000000001000000: n3396 = flagzer;
      29'b00000000000000000000000100000: n3396 = flagzer;
      29'b00000000000000000000000010000: n3396 = n3074;
      29'b00000000000000000000000001000: n3396 = flagzer;
      29'b00000000000000000000000000100: n3396 = flagzer;
      29'b00000000000000000000000000010: n3396 = flagzer;
      29'b00000000000000000000000000001: n3396 = flagzer;
      default: n3396 = flagzer;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3397 = flagcar;
      29'b01000000000000000000000000000: n3397 = flagcar;
      29'b00100000000000000000000000000: n3397 = flagcar;
      29'b00010000000000000000000000000: n3397 = flagcar;
      29'b00001000000000000000000000000: n3397 = flagcar;
      29'b00000100000000000000000000000: n3397 = n3346;
      29'b00000010000000000000000000000: n3397 = flagcar;
      29'b00000001000000000000000000000: n3397 = flagcar;
      29'b00000000100000000000000000000: n3397 = flagcar;
      29'b00000000010000000000000000000: n3397 = n3325;
      29'b00000000001000000000000000000: n3397 = flagcar;
      29'b00000000000100000000000000000: n3397 = n3301;
      29'b00000000000010000000000000000: n3397 = n3223;
      29'b00000000000001000000000000000: n3397 = flagcar;
      29'b00000000000000100000000000000: n3397 = flagcar;
      29'b00000000000000010000000000000: n3397 = flagcar;
      29'b00000000000000001000000000000: n3397 = flagcar;
      29'b00000000000000000100000000000: n3397 = n3122;
      29'b00000000000000000010000000000: n3397 = n3110;
      29'b00000000000000000001000000000: n3397 = n3099;
      29'b00000000000000000000100000000: n3397 = n3087;
      29'b00000000000000000000010000000: n3397 = flagcar;
      29'b00000000000000000000001000000: n3397 = flagcar;
      29'b00000000000000000000000100000: n3397 = flagcar;
      29'b00000000000000000000000010000: n3397 = n3075;
      29'b00000000000000000000000001000: n3397 = flagcar;
      29'b00000000000000000000000000100: n3397 = flagcar;
      29'b00000000000000000000000000010: n3397 = flagcar;
      29'b00000000000000000000000000001: n3397 = flagcar;
      default: n3397 = flagcar;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3403 = 5'b00111;
      29'b01000000000000000000000000000: n3403 = 5'b01101;
      29'b00100000000000000000000000000: n3403 = addressmode;
      29'b00010000000000000000000000000: n3403 = 5'b01101;
      29'b00001000000000000000000000000: n3403 = addressmode;
      29'b00000100000000000000000000000: n3403 = 5'b10000;
      29'b00000010000000000000000000000: n3403 = 5'b01111;
      29'b00000001000000000000000000000: n3403 = addressmode;
      29'b00000000100000000000000000000: n3403 = addressmode;
      29'b00000000010000000000000000000: n3403 = addressmode;
      29'b00000000001000000000000000000: n3403 = addressmode;
      29'b00000000000100000000000000000: n3403 = addressmode;
      29'b00000000000010000000000000000: n3403 = addressmode;
      29'b00000000000001000000000000000: n3403 = addressmode;
      29'b00000000000000100000000000000: n3403 = addressmode;
      29'b00000000000000010000000000000: n3403 = addressmode;
      29'b00000000000000001000000000000: n3403 = addressmode;
      29'b00000000000000000100000000000: n3403 = addressmode;
      29'b00000000000000000010000000000: n3403 = addressmode;
      29'b00000000000000000001000000000: n3403 = addressmode;
      29'b00000000000000000000100000000: n3403 = addressmode;
      29'b00000000000000000000010000000: n3403 = addressmode;
      29'b00000000000000000000001000000: n3403 = addressmode;
      29'b00000000000000000000000100000: n3403 = addressmode;
      29'b00000000000000000000000010000: n3403 = addressmode;
      29'b00000000000000000000000001000: n3403 = addressmode;
      29'b00000000000000000000000000100: n3403 = addressmode;
      29'b00000000000000000000000000010: n3403 = addressmode;
      29'b00000000000000000000000000001: n3403 = addressmode;
      default: n3403 = addressmode;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3409 = 6'b000101;
      29'b01000000000000000000000000000: n3409 = 6'b101001;
      29'b00100000000000000000000000000: n3409 = opcode;
      29'b00010000000000000000000000000: n3409 = 6'b101001;
      29'b00001000000000000000000000000: n3409 = opcode;
      29'b00000100000000000000000000000: n3409 = 6'b000101;
      29'b00000010000000000000000000000: n3409 = 6'b010101;
      29'b00000001000000000000000000000: n3409 = opcode;
      29'b00000000100000000000000000000: n3409 = opcode;
      29'b00000000010000000000000000000: n3409 = opcode;
      29'b00000000001000000000000000000: n3409 = opcode;
      29'b00000000000100000000000000000: n3409 = opcode;
      29'b00000000000010000000000000000: n3409 = opcode;
      29'b00000000000001000000000000000: n3409 = opcode;
      29'b00000000000000100000000000000: n3409 = opcode;
      29'b00000000000000010000000000000: n3409 = opcode;
      29'b00000000000000001000000000000: n3409 = opcode;
      29'b00000000000000000100000000000: n3409 = opcode;
      29'b00000000000000000010000000000: n3409 = opcode;
      29'b00000000000000000001000000000: n3409 = opcode;
      29'b00000000000000000000100000000: n3409 = opcode;
      29'b00000000000000000000010000000: n3409 = opcode;
      29'b00000000000000000000001000000: n3409 = opcode;
      29'b00000000000000000000000100000: n3409 = opcode;
      29'b00000000000000000000000010000: n3409 = opcode;
      29'b00000000000000000000000001000: n3409 = opcode;
      29'b00000000000000000000000000100: n3409 = opcode;
      29'b00000000000000000000000000010: n3409 = opcode;
      29'b00000000000000000000000000001: n3409 = opcode;
      default: n3409 = opcode;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3416 = 3'b010;
      29'b01000000000000000000000000000: n3416 = 3'b010;
      29'b00100000000000000000000000000: n3416 = 3'b000;
      29'b00010000000000000000000000000: n3416 = 3'b010;
      29'b00001000000000000000000000000: n3416 = 3'b000;
      29'b00000100000000000000000000000: n3416 = 3'b010;
      29'b00000010000000000000000000000: n3416 = 3'b010;
      29'b00000001000000000000000000000: n3416 = 3'b000;
      29'b00000000100000000000000000000: n3416 = 3'b000;
      29'b00000000010000000000000000000: n3416 = 3'b000;
      29'b00000000001000000000000000000: n3416 = 3'b000;
      29'b00000000000100000000000000000: n3416 = 3'b000;
      29'b00000000000010000000000000000: n3416 = 3'b000;
      29'b00000000000001000000000000000: n3416 = 3'b000;
      29'b00000000000000100000000000000: n3416 = 3'b000;
      29'b00000000000000010000000000000: n3416 = 3'b000;
      29'b00000000000000001000000000000: n3416 = 3'b000;
      29'b00000000000000000100000000000: n3416 = 3'b000;
      29'b00000000000000000010000000000: n3416 = 3'b000;
      29'b00000000000000000001000000000: n3416 = 3'b000;
      29'b00000000000000000000100000000: n3416 = 3'b000;
      29'b00000000000000000000010000000: n3416 = 3'b000;
      29'b00000000000000000000001000000: n3416 = 3'b000;
      29'b00000000000000000000000100000: n3416 = 3'b000;
      29'b00000000000000000000000010000: n3416 = 3'b000;
      29'b00000000000000000000000001000: n3416 = 3'b000;
      29'b00000000000000000000000000100: n3416 = 3'b000;
      29'b00000000000000000000000000010: n3416 = 3'b000;
      29'b00000000000000000000000000001: n3416 = 3'b000;
      default: n3416 = 3'b000;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3423 = 3'b011;
      29'b01000000000000000000000000000: n3423 = 3'b001;
      29'b00100000000000000000000000000: n3423 = instructionstep;
      29'b00010000000000000000000000000: n3423 = 3'b001;
      29'b00001000000000000000000000000: n3423 = instructionstep;
      29'b00000100000000000000000000000: n3423 = 3'b010;
      29'b00000010000000000000000000000: n3423 = 3'b010;
      29'b00000001000000000000000000000: n3423 = instructionstep;
      29'b00000000100000000000000000000: n3423 = instructionstep;
      29'b00000000010000000000000000000: n3423 = instructionstep;
      29'b00000000001000000000000000000: n3423 = instructionstep;
      29'b00000000000100000000000000000: n3423 = instructionstep;
      29'b00000000000010000000000000000: n3423 = instructionstep;
      29'b00000000000001000000000000000: n3423 = instructionstep;
      29'b00000000000000100000000000000: n3423 = instructionstep;
      29'b00000000000000010000000000000: n3423 = instructionstep;
      29'b00000000000000001000000000000: n3423 = instructionstep;
      29'b00000000000000000100000000000: n3423 = instructionstep;
      29'b00000000000000000010000000000: n3423 = instructionstep;
      29'b00000000000000000001000000000: n3423 = instructionstep;
      29'b00000000000000000000100000000: n3423 = instructionstep;
      29'b00000000000000000000010000000: n3423 = instructionstep;
      29'b00000000000000000000001000000: n3423 = instructionstep;
      29'b00000000000000000000000100000: n3423 = instructionstep;
      29'b00000000000000000000000010000: n3423 = instructionstep;
      29'b00000000000000000000000001000: n3423 = instructionstep;
      29'b00000000000000000000000000100: n3423 = instructionstep;
      29'b00000000000000000000000000010: n3423 = instructionstep;
      29'b00000000000000000000000000001: n3423 = instructionstep;
      default: n3423 = instructionstep;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3424 = op8;
      29'b01000000000000000000000000000: n3424 = n3365;
      29'b00100000000000000000000000000: n3424 = op8;
      29'b00010000000000000000000000000: n3424 = n3359;
      29'b00001000000000000000000000000: n3424 = op8;
      29'b00000100000000000000000000000: n3424 = op8;
      29'b00000010000000000000000000000: n3424 = op8;
      29'b00000001000000000000000000000: n3424 = op8;
      29'b00000000100000000000000000000: n3424 = op8;
      29'b00000000010000000000000000000: n3424 = op8;
      29'b00000000001000000000000000000: n3424 = op8;
      29'b00000000000100000000000000000: n3424 = op8;
      29'b00000000000010000000000000000: n3424 = op8;
      29'b00000000000001000000000000000: n3424 = n3157;
      29'b00000000000000100000000000000: n3424 = n3147;
      29'b00000000000000010000000000000: n3424 = n3138;
      29'b00000000000000001000000000000: n3424 = n3134;
      29'b00000000000000000100000000000: n3424 = n3124;
      29'b00000000000000000010000000000: n3424 = n3113;
      29'b00000000000000000001000000000: n3424 = n3101;
      29'b00000000000000000000100000000: n3424 = n3090;
      29'b00000000000000000000010000000: n3424 = op8;
      29'b00000000000000000000001000000: n3424 = op8;
      29'b00000000000000000000000100000: n3424 = op8;
      29'b00000000000000000000000010000: n3424 = op8;
      29'b00000000000000000000000001000: n3424 = op8;
      29'b00000000000000000000000000100: n3424 = op8;
      29'b00000000000000000000000000010: n3424 = op8;
      29'b00000000000000000000000000001: n3424 = op8;
      default: n3424 = op8;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3425 = op16;
      29'b01000000000000000000000000000: n3425 = op16;
      29'b00100000000000000000000000000: n3425 = op16;
      29'b00010000000000000000000000000: n3425 = op16;
      29'b00001000000000000000000000000: n3425 = op16;
      29'b00000100000000000000000000000: n3425 = op16;
      29'b00000010000000000000000000000: n3425 = n3337;
      29'b00000001000000000000000000000: n3425 = op16;
      29'b00000000100000000000000000000: n3425 = op16;
      29'b00000000010000000000000000000: n3425 = op16;
      29'b00000000001000000000000000000: n3425 = op16;
      29'b00000000000100000000000000000: n3425 = op16;
      29'b00000000000010000000000000000: n3425 = op16;
      29'b00000000000001000000000000000: n3425 = op16;
      29'b00000000000000100000000000000: n3425 = op16;
      29'b00000000000000010000000000000: n3425 = op16;
      29'b00000000000000001000000000000: n3425 = op16;
      29'b00000000000000000100000000000: n3425 = op16;
      29'b00000000000000000010000000000: n3425 = op16;
      29'b00000000000000000001000000000: n3425 = op16;
      29'b00000000000000000000100000000: n3425 = op16;
      29'b00000000000000000000010000000: n3425 = op16;
      29'b00000000000000000000001000000: n3425 = op16;
      29'b00000000000000000000000100000: n3425 = op16;
      29'b00000000000000000000000010000: n3425 = op16;
      29'b00000000000000000000000001000: n3425 = op16;
      29'b00000000000000000000000000100: n3425 = op16;
      29'b00000000000000000000000000010: n3425 = op16;
      29'b00000000000000000000000000001: n3425 = op16;
      default: n3425 = op16;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3431 = 1'b0;
      29'b01000000000000000000000000000: n3431 = 1'b0;
      29'b00100000000000000000000000000: n3431 = 1'b0;
      29'b00010000000000000000000000000: n3431 = 1'b0;
      29'b00001000000000000000000000000: n3431 = 1'b0;
      29'b00000100000000000000000000000: n3431 = 1'b0;
      29'b00000010000000000000000000000: n3431 = 1'b0;
      29'b00000001000000000000000000000: n3431 = 1'b0;
      29'b00000000100000000000000000000: n3431 = 1'b0;
      29'b00000000010000000000000000000: n3431 = 1'b0;
      29'b00000000001000000000000000000: n3431 = 1'b0;
      29'b00000000000100000000000000000: n3431 = 1'b0;
      29'b00000000000010000000000000000: n3431 = 1'b0;
      29'b00000000000001000000000000000: n3431 = 1'b1;
      29'b00000000000000100000000000000: n3431 = 1'b1;
      29'b00000000000000010000000000000: n3431 = 1'b1;
      29'b00000000000000001000000000000: n3431 = 1'b1;
      29'b00000000000000000100000000000: n3431 = n3130;
      29'b00000000000000000010000000000: n3431 = n3119;
      29'b00000000000000000001000000000: n3431 = n3107;
      29'b00000000000000000000100000000: n3431 = n3096;
      29'b00000000000000000000010000000: n3431 = 1'b0;
      29'b00000000000000000000001000000: n3431 = 1'b0;
      29'b00000000000000000000000100000: n3431 = 1'b0;
      29'b00000000000000000000000010000: n3431 = 1'b0;
      29'b00000000000000000000000001000: n3431 = 1'b0;
      29'b00000000000000000000000000100: n3431 = 1'b0;
      29'b00000000000000000000000000010: n3431 = 1'b0;
      29'b00000000000000000000000000001: n3431 = 1'b0;
      default: n3431 = 1'b0;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3449 = 1'b0;
      29'b01000000000000000000000000000: n3449 = 1'b0;
      29'b00100000000000000000000000000: n3449 = 1'b0;
      29'b00010000000000000000000000000: n3449 = 1'b0;
      29'b00001000000000000000000000000: n3449 = 1'b0;
      29'b00000100000000000000000000000: n3449 = 1'b0;
      29'b00000010000000000000000000000: n3449 = 1'b0;
      29'b00000001000000000000000000000: n3449 = 1'b0;
      29'b00000000100000000000000000000: n3449 = 1'b0;
      29'b00000000010000000000000000000: n3449 = 1'b1;
      29'b00000000001000000000000000000: n3449 = 1'b0;
      29'b00000000000100000000000000000: n3449 = 1'b1;
      29'b00000000000010000000000000000: n3449 = 1'b1;
      29'b00000000000001000000000000000: n3449 = 1'b0;
      29'b00000000000000100000000000000: n3449 = 1'b0;
      29'b00000000000000010000000000000: n3449 = 1'b1;
      29'b00000000000000001000000000000: n3449 = 1'b1;
      29'b00000000000000000100000000000: n3449 = 1'b1;
      29'b00000000000000000010000000000: n3449 = 1'b1;
      29'b00000000000000000001000000000: n3449 = 1'b1;
      29'b00000000000000000000100000000: n3449 = 1'b1;
      29'b00000000000000000000010000000: n3449 = 1'b1;
      29'b00000000000000000000001000000: n3449 = 1'b1;
      29'b00000000000000000000000100000: n3449 = 1'b1;
      29'b00000000000000000000000010000: n3449 = 1'b0;
      29'b00000000000000000000000001000: n3449 = 1'b0;
      29'b00000000000000000000000000100: n3449 = 1'b1;
      29'b00000000000000000000000000010: n3449 = 1'b1;
      29'b00000000000000000000000000001: n3449 = 1'b1;
      default: n3449 = 1'b0;
    endcase
  // cpu:608
  always @*
    case (n3370)
      29'b10000000000000000000000000000: n3451 = op8;
      29'b01000000000000000000000000000: n3451 = op8;
      29'b00100000000000000000000000000: n3451 = op8;
      29'b00010000000000000000000000000: n3451 = op8;
      29'b00001000000000000000000000000: n3451 = op8;
      29'b00000100000000000000000000000: n3451 = op8;
      29'b00000010000000000000000000000: n3451 = op8;
      29'b00000001000000000000000000000: n3451 = op8;
      29'b00000000100000000000000000000: n3451 = op8;
      29'b00000000010000000000000000000: n3451 = n3326;
      29'b00000000001000000000000000000: n3451 = op8;
      29'b00000000000100000000000000000: n3451 = n3302;
      29'b00000000000010000000000000000: n3451 = n3224;
      29'b00000000000001000000000000000: n3451 = n3157;
      29'b00000000000000100000000000000: n3451 = n3147;
      29'b00000000000000010000000000000: n3451 = n3138;
      29'b00000000000000001000000000000: n3451 = n3134;
      29'b00000000000000000100000000000: n3451 = n3124;
      29'b00000000000000000010000000000: n3451 = n3113;
      29'b00000000000000000001000000000: n3451 = n3101;
      29'b00000000000000000000100000000: n3451 = n3090;
      29'b00000000000000000000010000000: n3451 = n3084;
      29'b00000000000000000000001000000: n3451 = n3081;
      29'b00000000000000000000000100000: n3451 = n3078;
      29'b00000000000000000000000010000: n3451 = op8;
      29'b00000000000000000000000001000: n3451 = op8;
      29'b00000000000000000000000000100: n3451 = op8;
      29'b00000000000000000000000000010: n3451 = op8;
      29'b00000000000000000000000000001: n3451 = op8;
      default: n3451 = op8;
    endcase
  // cpu:816
  assign n3456 = n3451 == 8'b00000000;
  // cpu:816
  assign n3459 = n3456 ? 1'b1 : 1'b0;
  // cpu:817
  assign n3460 = n3451[7];
  // cpu:815
  assign n3461 = n3449 ? n3460 : n3387;
  // cpu:815
  assign n3462 = n3449 ? n3459 : n3396;
  // cpu:820
  assign n3465 = n3431 ? 1'b1 : 1'b0;
  // cpu:820
  assign n3467 = n3431 ? 1'b0 : n3960;
  // cpu:820
  assign n3468 = n3431 ? addrlast : n3961;
  // cpu:820
  assign n3469 = n3431 ? n3451 : n3962;
  // cpu:820
  assign n3471 = n3431 ? 1'b0 : n3379;
  // cpu:820
  assign n3473 = n3431 ? 6'b100111 : n3409;
  // cpu:820
  assign n3475 = n3431 ? 3'b100 : n3416;
  // cpu:513
  assign n3477 = n2749 ? 1'b1 : n3465;
  // cpu:513
  assign n3478 = n2749 ? n3041 : n3467;
  // cpu:513
  assign n3479 = n2749 ? n3044 : n3468;
  // cpu:513
  assign n3480 = n2749 ? n3046 : n3469;
  // cpu:513
  assign n3482 = n2749 ? 1'b0 : n3372;
  // cpu:513
  assign n3484 = n2749 ? 1'b0 : n3471;
  // cpu:513
  assign n3485 = n2749 ? n3048 : n3382;
  // cpu:513
  assign n3486 = n2749 ? rega : n3383;
  // cpu:513
  assign n3487 = n2749 ? regx : n3384;
  // cpu:513
  assign n3488 = n2749 ? regy : n3385;
  // cpu:513
  assign n3489 = n2749 ? n3050 : n3386;
  // cpu:513
  assign n3490 = n2749 ? flagneg : n3461;
  // cpu:513
  assign n3491 = n2749 ? flagovf : n3388;
  // cpu:513
  assign n3492 = n2749 ? flagbrk : n3389;
  // cpu:513
  assign n3493 = n2749 ? flagdez : n3392;
  // cpu:513
  assign n3494 = n2749 ? flagirq : n3395;
  // cpu:513
  assign n3495 = n2749 ? flagzer : n3462;
  // cpu:513
  assign n3496 = n2749 ? flagcar : n3397;
  // cpu:513
  assign n3497 = n2749 ? addressmode : n3403;
  // cpu:513
  assign n3498 = n2749 ? n3052 : n3473;
  // cpu:513
  assign n3499 = n2749 ? n3057 : n3475;
  // cpu:513
  assign n3500 = n2749 ? instructionstep : n3423;
  // cpu:513
  assign n3501 = n2749 ? op8 : n3424;
  // cpu:513
  assign n3502 = n2749 ? op16 : n3425;
  // cpu:513
  assign n3503 = n2749 ? n3060 : addrlast;
  // cpu:511
  assign n3511 = state == 3'b010;
  // cpu:835
  assign n3512 = {29'b0, instructionstep};  // uext
  // cpu:835
  assign n3514 = $signed(n3512) > $signed(32'b00000000000000000000000000000000);
  // cpu:836
  assign n3515 = {29'b0, instructionstep};  // uext
  // cpu:836
  assign n3517 = n3515 - 32'b00000000000000000000000000000001;
  // cpu:836
  assign n3518 = n3517[2:0];  // trunc
  // cpu:833
  assign n3519 = n3522 ? n3518 : instructionstep;
  // cpu:833
  assign n3521 = bus_done ? 3'b010 : state;
  // cpu:833
  assign n3522 = n3514 & bus_done;
  // cpu:832
  assign n3524 = state == 3'b100;
  // cpu:843
  assign n3525 = {29'b0, instructionstep};  // uext
  // cpu:843
  assign n3527 = $signed(n3525) > $signed(32'b00000000000000000000000000000000);
  // cpu:844
  assign n3528 = {29'b0, instructionstep};  // uext
  // cpu:844
  assign n3530 = n3528 - 32'b00000000000000000000000000000001;
  // cpu:844
  assign n3531 = n3530[2:0];  // trunc
  // cpu:843
  assign n3532 = n3527 ? n3531 : instructionstep;
  // cpu:850
  assign n3533 = {29'b0, instructionstep};  // uext
  // cpu:850
  assign n3535 = n3533 == 32'b00000000000000000000000000000001;
  // cpu:850
  assign n3536 = n3535 ? bus_dataread : op8;
  // cpu:849
  assign n3538 = addressmode == 5'b00000;
  // cpu:853
  assign n3539 = {29'b0, instructionstep};  // uext
  // cpu:853
  assign n3541 = n3539 == 32'b00000000000000000000000000000011;
  // cpu:152
  assign n3542 = op16[7:0];
  // cpu:853
  assign n3543 = n3541 ? bus_dataread : n3542;
  // cpu:854
  assign n3544 = {29'b0, instructionstep};  // uext
  // cpu:854
  assign n3546 = n3544 == 32'b00000000000000000000000000000010;
  // cpu:856
  assign n3548 = opcode == 6'b000101;
  // cpu:856
  assign n3550 = opcode == 6'b010111;
  // cpu:856
  assign n3551 = n3548 | n3550;
  // cpu:854
  assign n3553 = n3554 ? 3'b000 : n3532;
  // cpu:854
  assign n3554 = n3551 & n3546;
  // cpu:152
  assign n3555 = op16[15:8];
  // cpu:854
  assign n3556 = n3546 ? bus_dataread : n3555;
  // cpu:858
  assign n3557 = {29'b0, instructionstep};  // uext
  // cpu:858
  assign n3559 = n3557 == 32'b00000000000000000000000000000001;
  // cpu:858
  assign n3560 = n3559 ? bus_dataread : op8;
  // cpu:852
  assign n3562 = addressmode == 5'b00111;
  // cpu:852
  assign n3564 = addressmode == 5'b01000;
  // cpu:852
  assign n3565 = n3562 | n3564;
  // cpu:852
  assign n3567 = addressmode == 5'b01001;
  // cpu:852
  assign n3568 = n3565 | n3567;
  // cpu:861
  assign n3569 = {29'b0, instructionstep};  // uext
  // cpu:861
  assign n3571 = n3569 == 32'b00000000000000000000000000000100;
  // cpu:155
  assign n3572 = addrjmp[7:0];
  // cpu:861
  assign n3573 = n3571 ? bus_dataread : n3572;
  // cpu:862
  assign n3574 = {29'b0, instructionstep};  // uext
  // cpu:862
  assign n3576 = n3574 == 32'b00000000000000000000000000000011;
  // cpu:155
  assign n3577 = addrjmp[15:8];
  // cpu:862
  assign n3578 = n3576 ? bus_dataread : n3577;
  // cpu:863
  assign n3579 = {29'b0, instructionstep};  // uext
  // cpu:863
  assign n3581 = n3579 == 32'b00000000000000000000000000000010;
  // cpu:152
  assign n3582 = op16[7:0];
  // cpu:863
  assign n3583 = n3581 ? bus_dataread : n3582;
  // cpu:864
  assign n3584 = {29'b0, instructionstep};  // uext
  // cpu:864
  assign n3586 = n3584 == 32'b00000000000000000000000000000001;
  // cpu:152
  assign n3587 = op16[15:8];
  // cpu:864
  assign n3588 = n3586 ? bus_dataread : n3587;
  // cpu:860
  assign n3590 = addressmode == 5'b01010;
  // cpu:868
  assign n3591 = {29'b0, instructionstep};  // uext
  // cpu:868
  assign n3593 = n3591 == 32'b00000000000000000000000000000100;
  // cpu:155
  assign n3594 = addrjmp[7:0];
  // cpu:868
  assign n3595 = n3593 ? bus_dataread : n3594;
  // cpu:869
  assign n3596 = {29'b0, instructionstep};  // uext
  // cpu:869
  assign n3598 = n3596 == 32'b00000000000000000000000000000011;
  // cpu:869
  assign n3599 = addrjmp[7:0];
  // cpu:869
  assign n3600 = {bus_dataread, n3599};
  // cpu:869
  assign n3601 = {8'b0, regx};  // uext
  // cpu:869
  assign n3602 = n3600 + n3601;
  // cpu:155
  assign n3603 = addrjmp[15:8];
  // cpu:155
  assign n3604 = {n3603, n3595};
  // cpu:869
  assign n3605 = n3598 ? n3602 : n3604;
  // cpu:870
  assign n3606 = {29'b0, instructionstep};  // uext
  // cpu:870
  assign n3608 = n3606 == 32'b00000000000000000000000000000010;
  // cpu:152
  assign n3609 = op16[7:0];
  // cpu:870
  assign n3610 = n3608 ? bus_dataread : n3609;
  // cpu:871
  assign n3611 = {29'b0, instructionstep};  // uext
  // cpu:871
  assign n3613 = n3611 == 32'b00000000000000000000000000000001;
  // cpu:152
  assign n3614 = op16[15:8];
  // cpu:871
  assign n3615 = n3613 ? bus_dataread : n3614;
  // cpu:867
  assign n3617 = addressmode == 5'b01011;
  // cpu:873
  assign n3619 = addressmode == 5'b01110;
  // cpu:877
  assign n3620 = {29'b0, instructionstep};  // uext
  // cpu:877
  assign n3622 = n3620 == 32'b00000000000000000000000000000010;
  // cpu:152
  assign n3623 = op16[7:0];
  // cpu:877
  assign n3624 = n3622 ? bus_dataread : n3623;
  // cpu:878
  assign n3625 = {29'b0, instructionstep};  // uext
  // cpu:878
  assign n3627 = n3625 == 32'b00000000000000000000000000000001;
  // cpu:152
  assign n3628 = op16[15:8];
  // cpu:878
  assign n3629 = n3627 ? bus_dataread : n3628;
  // cpu:876
  assign n3631 = addressmode == 5'b10000;
  // cpu:881
  assign n3632 = {29'b0, instructionstep};  // uext
  // cpu:881
  assign n3634 = n3632 == 32'b00000000000000000000000000000010;
  // cpu:881
  assign n3635 = n3634 ? bus_dataread : addrzp;
  // cpu:882
  assign n3636 = {29'b0, instructionstep};  // uext
  // cpu:882
  assign n3638 = n3636 == 32'b00000000000000000000000000000001;
  // cpu:882
  assign n3639 = n3638 ? bus_dataread : op8;
  // cpu:880
  assign n3641 = addressmode == 5'b00001;
  // cpu:880
  assign n3643 = addressmode == 5'b00011;
  // cpu:880
  assign n3644 = n3641 | n3643;
  // cpu:880
  assign n3646 = addressmode == 5'b00100;
  // cpu:880
  assign n3647 = n3644 | n3646;
  // cpu:885
  assign n3648 = {29'b0, instructionstep};  // uext
  // cpu:885
  assign n3650 = n3648 == 32'b00000000000000000000000000000100;
  // cpu:885
  assign n3651 = bus_dataread + regx;
  // cpu:885
  assign n3652 = n3650 ? n3651 : addrzp;
  // cpu:886
  assign n3653 = {29'b0, instructionstep};  // uext
  // cpu:886
  assign n3655 = n3653 == 32'b00000000000000000000000000000011;
  // cpu:152
  assign n3656 = op16[7:0];
  // cpu:886
  assign n3657 = n3655 ? bus_dataread : n3656;
  // cpu:887
  assign n3658 = {29'b0, instructionstep};  // uext
  // cpu:887
  assign n3660 = n3658 == 32'b00000000000000000000000000000010;
  // cpu:152
  assign n3661 = op16[15:8];
  // cpu:887
  assign n3662 = n3660 ? bus_dataread : n3661;
  // cpu:888
  assign n3663 = {29'b0, instructionstep};  // uext
  // cpu:888
  assign n3665 = n3663 == 32'b00000000000000000000000000000001;
  // cpu:888
  assign n3666 = n3665 ? bus_dataread : op8;
  // cpu:884
  assign n3668 = addressmode == 5'b00010;
  // cpu:891
  assign n3669 = {29'b0, instructionstep};  // uext
  // cpu:891
  assign n3671 = n3669 == 32'b00000000000000000000000000000100;
  // cpu:891
  assign n3672 = n3671 ? bus_dataread : addrzp;
  // cpu:892
  assign n3673 = {29'b0, instructionstep};  // uext
  // cpu:892
  assign n3675 = n3673 == 32'b00000000000000000000000000000011;
  // cpu:152
  assign n3676 = op16[7:0];
  // cpu:892
  assign n3677 = n3675 ? bus_dataread : n3676;
  // cpu:893
  assign n3678 = {29'b0, instructionstep};  // uext
  // cpu:893
  assign n3680 = n3678 == 32'b00000000000000000000000000000010;
  // cpu:152
  assign n3681 = op16[15:8];
  // cpu:893
  assign n3682 = n3680 ? bus_dataread : n3681;
  // cpu:894
  assign n3683 = {29'b0, instructionstep};  // uext
  // cpu:894
  assign n3685 = n3683 == 32'b00000000000000000000000000000001;
  // cpu:894
  assign n3686 = n3685 ? bus_dataread : op8;
  // cpu:890
  assign n3688 = addressmode == 5'b00101;
  // cpu:890
  assign n3690 = addressmode == 5'b00110;
  // cpu:890
  assign n3691 = n3688 | n3690;
  // cpu:847
  assign n3692 = {n3691, n3668, n3647, n3631, n3619, n3617, n3590, n3568, n3538};
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3693 = n3532;
      9'b010000000: n3693 = n3532;
      9'b001000000: n3693 = n3532;
      9'b000100000: n3693 = n3532;
      9'b000010000: n3693 = n3532;
      9'b000001000: n3693 = n3532;
      9'b000000100: n3693 = n3532;
      9'b000000010: n3693 = n3553;
      9'b000000001: n3693 = n3532;
      default: n3693 = n3532;
    endcase
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3694 = n3686;
      9'b010000000: n3694 = n3666;
      9'b001000000: n3694 = n3639;
      9'b000100000: n3694 = op8;
      9'b000010000: n3694 = bus_dataread;
      9'b000001000: n3694 = op8;
      9'b000000100: n3694 = op8;
      9'b000000010: n3694 = n3560;
      9'b000000001: n3694 = n3536;
      default: n3694 = op8;
    endcase
  // cpu:152
  assign n3695 = op16[7:0];
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3696 = n3677;
      9'b010000000: n3696 = n3657;
      9'b001000000: n3696 = n3695;
      9'b000100000: n3696 = n3624;
      9'b000010000: n3696 = n3695;
      9'b000001000: n3696 = n3610;
      9'b000000100: n3696 = n3583;
      9'b000000010: n3696 = n3543;
      9'b000000001: n3696 = n3695;
      default: n3696 = n3695;
    endcase
  // cpu:152
  assign n3697 = op16[15:8];
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3698 = n3682;
      9'b010000000: n3698 = n3662;
      9'b001000000: n3698 = n3697;
      9'b000100000: n3698 = n3629;
      9'b000010000: n3698 = n3697;
      9'b000001000: n3698 = n3615;
      9'b000000100: n3698 = n3588;
      9'b000000010: n3698 = n3556;
      9'b000000001: n3698 = n3697;
      default: n3698 = n3697;
    endcase
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3699 = n3672;
      9'b010000000: n3699 = n3652;
      9'b001000000: n3699 = n3635;
      9'b000100000: n3699 = addrzp;
      9'b000010000: n3699 = addrzp;
      9'b000001000: n3699 = addrzp;
      9'b000000100: n3699 = addrzp;
      9'b000000010: n3699 = addrzp;
      9'b000000001: n3699 = addrzp;
      default: n3699 = addrzp;
    endcase
  // cpu:869
  assign n3700 = n3605[7:0];
  // cpu:155
  assign n3701 = addrjmp[7:0];
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3702 = n3701;
      9'b010000000: n3702 = n3701;
      9'b001000000: n3702 = n3701;
      9'b000100000: n3702 = n3701;
      9'b000010000: n3702 = n3701;
      9'b000001000: n3702 = n3700;
      9'b000000100: n3702 = n3573;
      9'b000000010: n3702 = n3701;
      9'b000000001: n3702 = n3701;
      default: n3702 = n3701;
    endcase
  // cpu:869
  assign n3703 = n3605[15:8];
  // cpu:155
  assign n3704 = addrjmp[15:8];
  // cpu:847
  always @*
    case (n3692)
      9'b100000000: n3705 = n3704;
      9'b010000000: n3705 = n3704;
      9'b001000000: n3705 = n3704;
      9'b000100000: n3705 = n3704;
      9'b000010000: n3705 = n3704;
      9'b000001000: n3705 = n3703;
      9'b000000100: n3705 = n3578;
      9'b000000010: n3705 = n3704;
      9'b000000001: n3705 = n3704;
      default: n3705 = n3704;
    endcase
  // cpu:841
  assign n3707 = bus_done ? 3'b010 : state;
  // cpu:841
  assign n3708 = bus_done ? n3693 : instructionstep;
  // cpu:841
  assign n3709 = bus_done ? n3694 : op8;
  // cpu:841
  assign n3710 = {n3698, n3696};
  // cpu:841
  assign n3711 = bus_done ? n3710 : op16;
  // cpu:841
  assign n3712 = bus_done ? n3699 : addrzp;
  // cpu:841
  assign n3713 = {n3705, n3702};
  // cpu:841
  assign n3714 = bus_done ? n3713 : addrjmp;
  // cpu:840
  assign n3716 = state == 3'b011;
  // cpu:271
  assign n3717 = {n3716, n3524, n3511, n2746, n1657};
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3720 = 1'b0;
      5'b01000: n3720 = 1'b0;
      5'b00100: n3720 = n3477;
      5'b00010: n3720 = 1'b0;
      5'b00001: n3720 = n1645;
      default: n3720 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3723 = n3960;
      5'b01000: n3723 = n3960;
      5'b00100: n3723 = n3478;
      5'b00010: n3723 = n3960;
      5'b00001: n3723 = n1646;
      default: n3723 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3725 = n3961;
      5'b01000: n3725 = n3961;
      5'b00100: n3725 = n3479;
      5'b00010: n3725 = n3961;
      5'b00001: n3725 = n1647;
      default: n3725 = 16'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3727 = n3962;
      5'b01000: n3727 = n3962;
      5'b00100: n3727 = n3480;
      5'b00010: n3727 = n3962;
      5'b00001: n3727 = n3962;
      default: n3727 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3730 = 1'b0;
      5'b01000: n3730 = 1'b0;
      5'b00100: n3730 = n3482;
      5'b00010: n3730 = 1'b0;
      5'b00001: n3730 = 1'b0;
      default: n3730 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3734 = 1'b0;
      5'b01000: n3734 = 1'b0;
      5'b00100: n3734 = n3484;
      5'b00010: n3734 = 1'b0;
      5'b00001: n3734 = 1'b0;
      default: n3734 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3736 = pc;
      5'b01000: n3736 = pc;
      5'b00100: n3736 = n3485;
      5'b00010: n3736 = pc;
      5'b00001: n3736 = n1648;
      default: n3736 = 16'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3738 = rega;
      5'b01000: n3738 = rega;
      5'b00100: n3738 = n3486;
      5'b00010: n3738 = rega;
      5'b00001: n3738 = rega;
      default: n3738 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3740 = regx;
      5'b01000: n3740 = regx;
      5'b00100: n3740 = n3487;
      5'b00010: n3740 = regx;
      5'b00001: n3740 = regx;
      default: n3740 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3742 = regy;
      5'b01000: n3742 = regy;
      5'b00100: n3742 = n3488;
      5'b00010: n3742 = regy;
      5'b00001: n3742 = regy;
      default: n3742 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3744 = regs;
      5'b01000: n3744 = regs;
      5'b00100: n3744 = n3489;
      5'b00010: n3744 = regs;
      5'b00001: n3744 = regs;
      default: n3744 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3746 = flagneg;
      5'b01000: n3746 = flagneg;
      5'b00100: n3746 = n3490;
      5'b00010: n3746 = flagneg;
      5'b00001: n3746 = flagneg;
      default: n3746 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3748 = flagovf;
      5'b01000: n3748 = flagovf;
      5'b00100: n3748 = n3491;
      5'b00010: n3748 = n2726;
      5'b00001: n3748 = flagovf;
      default: n3748 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3750 = flagbrk;
      5'b01000: n3750 = flagbrk;
      5'b00100: n3750 = n3492;
      5'b00010: n3750 = flagbrk;
      5'b00001: n3750 = flagbrk;
      default: n3750 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3752 = flagdez;
      5'b01000: n3752 = flagdez;
      5'b00100: n3752 = n3493;
      5'b00010: n3752 = n2727;
      5'b00001: n3752 = flagdez;
      default: n3752 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3754 = flagirq;
      5'b01000: n3754 = flagirq;
      5'b00100: n3754 = n3494;
      5'b00010: n3754 = n2728;
      5'b00001: n3754 = flagirq;
      default: n3754 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3756 = flagzer;
      5'b01000: n3756 = flagzer;
      5'b00100: n3756 = n3495;
      5'b00010: n3756 = flagzer;
      5'b00001: n3756 = flagzer;
      default: n3756 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3758 = flagcar;
      5'b01000: n3758 = flagcar;
      5'b00100: n3758 = n3496;
      5'b00010: n3758 = n2729;
      5'b00001: n3758 = flagcar;
      default: n3758 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3760 = addressmode;
      5'b01000: n3760 = addressmode;
      5'b00100: n3760 = n3497;
      5'b00010: n3760 = n2730;
      5'b00001: n3760 = n1633;
      default: n3760 = 5'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3762 = opcode;
      5'b01000: n3762 = opcode;
      5'b00100: n3762 = n3498;
      5'b00010: n3762 = n2731;
      5'b00001: n3762 = n1635;
      default: n3762 = 6'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3764 = n3707;
      5'b01000: n3764 = n3521;
      5'b00100: n3764 = n3499;
      5'b00010: n3764 = n2733;
      5'b00001: n3764 = n1651;
      default: n3764 = 3'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3766 = n3708;
      5'b01000: n3766 = n3519;
      5'b00100: n3766 = n3500;
      5'b00010: n3766 = n2734;
      5'b00001: n3766 = n1640;
      default: n3766 = 3'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3768 = n3709;
      5'b01000: n3768 = op8;
      5'b00100: n3768 = n3501;
      5'b00010: n3768 = n2735;
      5'b00001: n3768 = op8;
      default: n3768 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3770 = n3711;
      5'b01000: n3770 = op16;
      5'b00100: n3770 = n3502;
      5'b00010: n3770 = n2736;
      5'b00001: n3770 = n1641;
      default: n3770 = 16'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3772 = n3712;
      5'b01000: n3772 = addrzp;
      5'b00100: n3772 = addrzp;
      5'b00010: n3772 = addrzp;
      5'b00001: n3772 = addrzp;
      default: n3772 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3774 = n3714;
      5'b01000: n3774 = addrjmp;
      5'b00100: n3774 = addrjmp;
      5'b00010: n3774 = addrjmp;
      5'b00001: n3774 = addrjmp;
      default: n3774 = 16'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3776 = addrlast;
      5'b01000: n3776 = addrlast;
      5'b00100: n3776 = n3503;
      5'b00010: n3776 = addrlast;
      5'b00001: n3776 = addrlast;
      default: n3776 = 16'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3778 = branchtaken;
      5'b01000: n3778 = branchtaken;
      5'b00100: n3778 = branchtaken;
      5'b00010: n3778 = n2737;
      5'b00001: n3778 = branchtaken;
      default: n3778 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3780 = isstore;
      5'b01000: n3780 = isstore;
      5'b00100: n3780 = isstore;
      5'b00010: n3780 = n2738;
      5'b00001: n3780 = isstore;
      default: n3780 = 1'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3782 = opsecond;
      5'b01000: n3782 = opsecond;
      5'b00100: n3782 = opsecond;
      5'b00010: n3782 = n2739;
      5'b00001: n3782 = opsecond;
      default: n3782 = 8'bX;
    endcase
  // cpu:271
  always @*
    case (n3717)
      5'b10000: n3784 = opcodebyte_last;
      5'b01000: n3784 = opcodebyte_last;
      5'b00100: n3784 = opcodebyte_last;
      5'b00010: n3784 = n2740;
      5'b00001: n3784 = opcodebyte_last;
      default: n3784 = 8'bX;
    endcase
  // cpu:262
  assign n3809 = ce ? n3720 : n3959;
  // cpu:262
  assign n3810 = ce ? n3723 : n3960;
  // cpu:262
  assign n3811 = ce ? n3725 : n3961;
  // cpu:262
  assign n3812 = ce ? n3727 : n3962;
  // cpu:262
  assign n3813 = ce ? n3730 : n3963;
  // cpu:262
  assign n3815 = ce ? n3734 : 1'b0;
  // cpu:262
  assign n3816 = ce ? n3736 : pc;
  // cpu:262
  assign n3817 = ce ? n3738 : rega;
  // cpu:262
  assign n3818 = ce ? n3740 : regx;
  // cpu:262
  assign n3819 = ce ? n3742 : regy;
  // cpu:262
  assign n3820 = ce ? n3744 : regs;
  // cpu:262
  assign n3821 = ce ? n3746 : flagneg;
  // cpu:262
  assign n3822 = ce ? n3748 : flagovf;
  // cpu:262
  assign n3823 = ce ? n3750 : flagbrk;
  // cpu:262
  assign n3824 = ce ? n3752 : flagdez;
  // cpu:262
  assign n3825 = ce ? n3754 : flagirq;
  // cpu:262
  assign n3826 = ce ? n3756 : flagzer;
  // cpu:262
  assign n3827 = ce ? n3758 : flagcar;
  // cpu:262
  assign n3828 = ce ? n3760 : addressmode;
  // cpu:262
  assign n3829 = ce ? n3762 : opcode;
  // cpu:262
  assign n3830 = ce ? n3764 : state;
  // cpu:262
  assign n3831 = ce ? n3766 : instructionstep;
  // cpu:262
  assign n3832 = ce ? n3768 : op8;
  // cpu:262
  assign n3833 = ce ? n3770 : op16;
  // cpu:262
  assign n3834 = ce ? n3772 : addrzp;
  // cpu:262
  assign n3835 = ce ? n3774 : addrjmp;
  // cpu:262
  assign n3836 = ce ? n3776 : addrlast;
  // cpu:262
  assign n3837 = ce ? n3778 : branchtaken;
  // cpu:262
  assign n3838 = ce ? n3780 : isstore;
  // cpu:262
  assign n3839 = ce ? n3782 : opsecond;
  // cpu:262
  assign n3840 = ce ? n3784 : opcodebyte_last;
  // cpu:230
  assign n3854 = reset ? 1'b0 : n3809;
  // cpu:230
  assign n3855 = reset ? n3960 : n3810;
  // cpu:230
  assign n3856 = reset ? n3961 : n3811;
  // cpu:230
  assign n3857 = reset ? n3962 : n3812;
  // cpu:230
  assign n3859 = reset ? 1'b0 : n3813;
  // cpu:230
  assign n3861 = reset ? 1'b0 : n3815;
  // cpu:230
  assign n3863 = reset ? n1601 : n3816;
  // cpu:230
  assign n3864 = reset ? n1602 : n3817;
  // cpu:230
  assign n3865 = reset ? n1603 : n3818;
  // cpu:230
  assign n3866 = reset ? n1604 : n3819;
  // cpu:230
  assign n3867 = reset ? n1605 : n3820;
  // cpu:230
  assign n3868 = reset ? n1606 : n3821;
  // cpu:230
  assign n3869 = reset ? n1607 : n3822;
  // cpu:230
  assign n3870 = reset ? n1608 : n3823;
  // cpu:230
  assign n3871 = reset ? n1609 : n3824;
  // cpu:230
  assign n3872 = reset ? n1610 : n3825;
  // cpu:230
  assign n3873 = reset ? n1611 : n3826;
  // cpu:230
  assign n3874 = reset ? n1612 : n3827;
  // cpu:230
  assign n3877 = reset ? addressmode : n3828;
  // cpu:230
  assign n3878 = reset ? opcode : n3829;
  // cpu:230
  assign n3880 = reset ? 3'b000 : n3830;
  // cpu:230
  assign n3881 = reset ? instructionstep : n3831;
  // cpu:230
  assign n3882 = reset ? op8 : n3832;
  // cpu:230
  assign n3883 = reset ? op16 : n3833;
  // cpu:230
  assign n3884 = reset ? addrzp : n3834;
  // cpu:230
  assign n3885 = reset ? addrjmp : n3835;
  // cpu:230
  assign n3886 = reset ? addrlast : n3836;
  // cpu:230
  assign n3887 = reset ? branchtaken : n3837;
  // cpu:230
  assign n3888 = reset ? isstore : n3838;
  // cpu:230
  assign n3889 = reset ? opsecond : n3839;
  // cpu:230
  assign n3891 = reset ? 8'b00000000 : n3840;
  // cpu:230
  assign n3893 = reset ? 1'b0 : n1597;
  // cpu:923
  assign n3954 = irqrequest | irqrequest_in;
  // cpu:165
  assign n3957 = {irqrequest, regp, regs, regy, regx, rega, pc};
  // cpu:38
  assign n3958 = {opcodebyte_last, n3954, sleep, flagcar, flagzer, flagirq, flagdez, flagbrk, flagovf, flagneg, regp, regs, regy, regx, rega, pc};
  // cpu:222
  always @(posedge clk)
    n3959 <= n3854;
  initial
    n3959 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3960 <= n3855;
  initial
    n3960 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3961 <= n3856;
  initial
    n3961 = 16'b0000000000000000;
  // cpu:222
  always @(posedge clk)
    n3962 <= n3857;
  initial
    n3962 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3963 <= n3859;
  initial
    n3963 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3964 <= n3861;
  initial
    n3964 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3965 <= n3863;
  initial
    n3965 = 16'b0000000000000000;
  // cpu:222
  always @(posedge clk)
    n3966 <= n3864;
  initial
    n3966 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3967 <= n3865;
  initial
    n3967 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3968 <= n3866;
  initial
    n3968 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3969 <= n3867;
  initial
    n3969 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3970 <= n3868;
  initial
    n3970 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3971 <= n3869;
  initial
    n3971 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3972 <= n3870;
  initial
    n3972 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3973 <= n3871;
  initial
    n3973 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3974 <= n3872;
  initial
    n3974 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3975 <= n3873;
  initial
    n3975 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3976 <= n3874;
  initial
    n3976 = 1'b0;
  // cpu:222
  assign n3977 = reset ? 1'b0 : sleep;
  // cpu:222
  always @(posedge clk)
    n3978 <= n3977;
  initial
    n3978 = 1'b0;
  // cpu:186
  always @(posedge clk)
    n3979 <= n1580;
  initial
    n3979 = 1'b0;
  // cpu:222
  always @(posedge clk)
    n3980 <= n3877;
  // cpu:222
  always @(posedge clk)
    n3981 <= n3878;
  // cpu:222
  always @(posedge clk)
    n3982 <= n3880;
  // cpu:222
  always @(posedge clk)
    n3983 <= n3881;
  // cpu:222
  always @(posedge clk)
    n3984 <= n3882;
  // cpu:222
  always @(posedge clk)
    n3985 <= n3883;
  // cpu:222
  always @(posedge clk)
    n3986 <= n3884;
  // cpu:222
  always @(posedge clk)
    n3987 <= n3885;
  // cpu:222
  always @(posedge clk)
    n3988 <= n3886;
  // cpu:222
  always @(posedge clk)
    n3989 <= n3887;
  // cpu:222
  always @(posedge clk)
    n3990 <= n3888;
  // cpu:222
  always @(posedge clk)
    n3991 <= n3889;
  // cpu:222
  always @(posedge clk)
    n3992 <= n3891;
  initial
    n3992 = 8'b00000000;
  // cpu:222
  always @(posedge clk)
    n3993 <= n3893;
  initial
    n3993 = 1'b0;
endmodule
