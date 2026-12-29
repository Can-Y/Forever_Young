// SMS_MiSTer + TV11 port. See NOTICES.txt for original credits and terms.
module mapper_detect_Bbehavioral
  (input  clk_sys,
   input  romcl,
   input  [24:0] romad,
   input  [7:0] romdt,
   input  romen,
   input  reset_n,
   input  ss_freeze,
   input  bootloader_n,
   input  gg,
   input  [15:0] a,
   input  wr_n,
   input  mreq_n,
   input  mapper_lock,
   input  mapper_codies_force,
   input  mapper_dahjee_a_force,
   input  mapper_linear_force,
   input  mapper_zemina_force,
   input  mapper_evolution,
   input  mapper_4pak,
   input  mapper_codies,
   input  mapper_set,
   input  [63:0] mapper_in,
   input  [95:0] evolution_ss_in,
   output mapper_manual_force_o,
   output sega_mapper_write_seen_o,
   output [7:0] rom_size_pages_o,
   output [31:0] rom_crc32_o,
   output detect_zemina_static_o,
   output detect_codies_static_o,
   output detect_castle_o,
   output detect_dahjee_a_o,
   output detect_linear_o,
   output detect_wonderkid_o,
   output detect_sega_locked_o,
   output mapper_janggun_o,
   output mapper_castle_o,
   output mapper_nemesis_auto_o,
   output mapper_wonderkid_o,
   output mapper_linear_o,
   output mapper_sega_locked_o,
   output mapper_dahjee_a_o,
   output mapper_eeprom_o,
   output use_zem_o);
  wire [7:0] rom_size_pages;
  wire [15:0] rom_crc16_run;
  wire detect_zemina_static;
  wire [1:0] zem_scan_state;
  wire [7:0] zem_scan_lo;
  wire [6:0] zem_count_0002;
  wire [6:0] zem_count_ffff;
  wire detect_dahjee_static;
  wire [7:0] dahjee_prev2;
  wire [7:0] dahjee_prev1;
  wire [1:0] dahjee_skip;
  wire [13:0] dahjee_count_23;
  wire [13:0] dahjee_count_def;
  wire dahjee_region_ff;
  wire [7:0] codies_byte_fe0;
  wire [7:0] codies_byte_fe3;
  wire detect_codies_static;
  wire [9:0] castle_signature_match;
  wire detect_castle_static;
  wire [31:0] rom_crc32;
  wire detect_castle;
  wire detect_dahjee_a;
  wire detect_linear;
  wire detect_wonderkid;
  wire detect_sega_locked;
  wire [1:0] wonderkid_write_count;
  wire bank_write_seen;
  wire sega_mapper_write_seen;
  wire [15:0] mapper_detect_ticks;
  wire [7:0] rom_page0_byte0;
  wire [7:0] rom_page0_byte1;
  wire mapper_nemesis_auto;
  wire use_zem;
  wire mapper_eeprom;
  wire mapper_manual_force;
  wire mapper_castle;
  wire mapper_wonderkid;
  wire mapper_linear;
  wire mapper_sega_locked;
  wire mapper_dahjee_a;
  wire mapper_janggun;
  wire n1156;
  wire n1157;
  wire n1158;
  wire n1159;
  wire n1160;
  wire n1161;
  wire n1163;
  wire [31:0] n1165;
  wire n1167;
  wire n1168;
  wire n1169;
  wire n1172;
  wire n1173;
  wire n1174;
  wire n1175;
  wire n1176;
  wire n1179;
  wire n1180;
  wire n1181;
  wire n1183;
  wire n1184;
  wire n1185;
  wire n1188;
  wire n1189;
  wire n1190;
  wire n1192;
  wire n1193;
  wire n1194;
  wire n1195;
  wire n1198;
  wire n1200;
  wire n1201;
  wire n1202;
  wire n1203;
  wire n1204;
  wire n1207;
  wire n1208;
  wire n1209;
  wire n1210;
  wire n1211;
  wire n1214;
  wire n1216;
  wire n1217;
  wire n1218;
  wire n1219;
  wire n1220;
  wire n1221;
  wire n1222;
  wire n1223;
  wire [31:0] n1227;
  wire n1229;
  wire [31:0] n1231;
  wire n1233;
  wire n1234;
  wire [31:0] n1236;
  wire n1238;
  wire n1239;
  wire [31:0] n1241;
  wire n1243;
  wire n1244;
  wire [31:0] n1246;
  wire n1248;
  wire n1249;
  wire [31:0] n1251;
  wire n1253;
  wire n1254;
  wire [31:0] n1256;
  wire n1258;
  wire n1259;
  wire [31:0] n1261;
  wire n1263;
  wire n1264;
  wire [31:0] n1266;
  wire n1268;
  wire n1269;
  wire [31:0] n1271;
  wire n1273;
  wire n1274;
  wire [31:0] n1276;
  wire n1278;
  wire n1279;
  wire [31:0] n1281;
  wire n1283;
  wire n1284;
  wire [31:0] n1286;
  wire n1288;
  wire n1289;
  wire n1290;
  wire n1293;
  wire n1295;
  wire n1297;
  wire n1299;
  wire n1301;
  wire n1302;
  wire n1303;
  wire n1305;
  wire n1308;
  wire n1309;
  wire n1310;
  wire n1311;
  wire n1312;
  wire n1317;
  wire [15:0] n1318;
  wire n1320;
  wire n1321;
  wire n1322;
  wire n1323;
  wire n1324;
  wire n1325;
  wire n1326;
  wire n1328;
  wire n1330;
  wire n1332;
  wire n1334;
  wire n1336;
  wire n1337;
  wire n1338;
  wire n1340;
  wire n1341;
  wire [15:0] n1343;
  wire [15:0] n1344;
  wire n1346;
  wire n1348;
  wire n1350;
  wire n1352;
  wire n1354;
  wire [1:0] n1356;
  wire n1358;
  wire n1360;
  wire [15:0] n1362;
  wire n1363;
  wire n1364;
  wire n1365;
  wire n1366;
  wire n1368;
  wire n1369;
  wire n1370;
  wire n1371;
  wire n1372;
  wire n1374;
  wire n1375;
  wire n1376;
  wire n1377;
  wire n1378;
  wire n1379;
  wire n1380;
  wire n1381;
  wire n1382;
  wire n1383;
  wire n1384;
  wire [31:0] n1385;
  wire n1387;
  wire [31:0] n1388;
  wire [31:0] n1390;
  wire [1:0] n1391;
  wire [1:0] n1392;
  wire [31:0] n1393;
  wire n1395;
  wire n1397;
  wire n1399;
  wire n1400;
  wire n1402;
  wire n1403;
  wire n1404;
  wire n1405;
  wire n1407;
  wire n1409;
  wire n1410;
  wire n1412;
  wire n1413;
  wire n1415;
  wire n1416;
  wire n1418;
  wire n1419;
  wire n1421;
  wire n1422;
  wire [13:0] n1423;
  wire n1425;
  wire n1426;
  wire n1428;
  wire [13:0] n1429;
  wire n1431;
  wire n1433;
  wire [13:0] n1434;
  wire n1436;
  wire n1438;
  wire n1439;
  wire n1441;
  wire n1442;
  wire n1444;
  wire n1445;
  wire [1:0] n1447;
  wire n1448;
  wire [1:0] n1449;
  wire n1450;
  wire n1451;
  wire n1452;
  wire n1453;
  wire n1454;
  wire n1455;
  wire n1456;
  wire n1457;
  wire n1458;
  wire n1459;
  wire n1460;
  wire n1461;
  wire n1462;
  wire n1463;
  wire n1464;
  wire n1465;
  wire n1466;
  wire n1467;
  wire n1469;
  wire n1471;
  wire n1472;
  wire [2:0] n1473;
  wire n1475;
  wire n1476;
  wire n1478;
  wire n1479;
  wire n1481;
  wire n1482;
  wire n1483;
  wire n1485;
  wire n1486;
  wire n1488;
  wire n1489;
  wire n1490;
  wire n1492;
  wire n1494;
  wire n1495;
  wire n1496;
  wire n1498;
  wire n1499;
  wire n1500;
  wire n1501;
  wire n1502;
  wire n1503;
  wire n1504;
  wire n1505;
  wire [1:0] n1507;
  wire n1509;
  wire n1511;
  wire [15:0] n1513;
  wire n1515;
  wire n1517;
  wire n1519;
  wire n1521;
  wire n1523;
  wire [1:0] n1525;
  wire n1527;
  wire n1529;
  wire [15:0] n1531;
  wire n1548;
  wire n1550;
  wire n1552;
  wire n1553;
  wire [30:0] n1554;
  wire [31:0] n1555;
  wire [31:0] n1557;
  wire [3:0] n1558;
  wire n1567;
  wire [9:0] n1571;
  wire n1573;
  wire n1576;
  wire [9:0] n1578;
  wire n1579;
  wire [9:0] n1583;
  wire n1585;
  wire n1602;
  wire [7:0] n1604;
  wire n1606;
  wire [1:0] n1608;
  wire [7:0] n1610;
  wire [6:0] n1612;
  wire [6:0] n1614;
  wire [7:0] n1616;
  wire [7:0] n1618;
  wire [12:0] n1619;
  wire n1621;
  localparam [15:0] n1628 = 16'b1111111111111111;
  wire n1629;
  wire n1630;
  wire n1631;
  localparam [15:0] n1632 = 16'b1111111111111111;
  wire [14:0] n1633;
  wire [15:0] n1635;
  wire [15:0] n1637;
  localparam [15:0] n1638 = 16'b1111111111111111;
  wire [14:0] n1639;
  wire [15:0] n1641;
  wire [15:0] n1642;
  wire n1644;
  wire n1645;
  wire n1646;
  wire [14:0] n1647;
  wire [15:0] n1649;
  wire [15:0] n1651;
  wire [14:0] n1652;
  wire [15:0] n1654;
  wire [15:0] n1655;
  wire n1656;
  wire n1657;
  wire n1658;
  wire [14:0] n1659;
  wire [15:0] n1661;
  wire [15:0] n1663;
  wire [14:0] n1664;
  wire [15:0] n1666;
  wire [15:0] n1667;
  wire n1668;
  wire n1669;
  wire n1670;
  wire [14:0] n1671;
  wire [15:0] n1673;
  wire [15:0] n1675;
  wire [14:0] n1676;
  wire [15:0] n1678;
  wire [15:0] n1679;
  wire n1680;
  wire n1681;
  wire n1682;
  wire [14:0] n1683;
  wire [15:0] n1685;
  wire [15:0] n1687;
  wire [14:0] n1688;
  wire [15:0] n1690;
  wire [15:0] n1691;
  wire n1692;
  wire n1693;
  wire n1694;
  wire [14:0] n1695;
  wire [15:0] n1697;
  wire [15:0] n1699;
  wire [14:0] n1700;
  wire [15:0] n1702;
  wire [15:0] n1703;
  wire n1704;
  wire n1705;
  wire n1706;
  wire [14:0] n1707;
  wire [15:0] n1709;
  wire [15:0] n1711;
  wire [14:0] n1712;
  wire [15:0] n1714;
  wire [15:0] n1715;
  wire n1716;
  wire n1717;
  wire n1718;
  wire [14:0] n1719;
  wire [15:0] n1721;
  wire [15:0] n1723;
  wire [14:0] n1724;
  wire [15:0] n1726;
  wire [15:0] n1727;
  wire n1735;
  wire n1736;
  wire n1737;
  wire [14:0] n1738;
  wire [15:0] n1740;
  wire [15:0] n1742;
  wire [14:0] n1743;
  wire [15:0] n1745;
  wire [15:0] n1746;
  wire n1747;
  wire n1748;
  wire n1749;
  wire [14:0] n1750;
  wire [15:0] n1752;
  wire [15:0] n1754;
  wire [14:0] n1755;
  wire [15:0] n1757;
  wire [15:0] n1758;
  wire n1759;
  wire n1760;
  wire n1761;
  wire [14:0] n1762;
  wire [15:0] n1764;
  wire [15:0] n1766;
  wire [14:0] n1767;
  wire [15:0] n1769;
  wire [15:0] n1770;
  wire n1771;
  wire n1772;
  wire n1773;
  wire [14:0] n1774;
  wire [15:0] n1776;
  wire [15:0] n1778;
  wire [14:0] n1779;
  wire [15:0] n1781;
  wire [15:0] n1782;
  wire n1783;
  wire n1784;
  wire n1785;
  wire [14:0] n1786;
  wire [15:0] n1788;
  wire [15:0] n1790;
  wire [14:0] n1791;
  wire [15:0] n1793;
  wire [15:0] n1794;
  wire n1795;
  wire n1796;
  wire n1797;
  wire [14:0] n1798;
  wire [15:0] n1800;
  wire [15:0] n1802;
  wire [14:0] n1803;
  wire [15:0] n1805;
  wire [15:0] n1806;
  wire n1807;
  wire n1808;
  wire n1809;
  wire [14:0] n1810;
  wire [15:0] n1812;
  wire [15:0] n1814;
  wire [14:0] n1815;
  wire [15:0] n1817;
  wire [15:0] n1818;
  wire n1819;
  wire n1820;
  wire n1821;
  wire [14:0] n1822;
  wire [15:0] n1824;
  wire [15:0] n1826;
  wire [14:0] n1827;
  wire [15:0] n1829;
  wire [15:0] n1830;
  wire [15:0] n1831;
  wire [12:0] n1832;
  wire n1834;
  wire [7:0] n1835;
  wire n1837;
  wire [7:0] n1838;
  wire n1839;
  wire [7:0] n1840;
  wire n1842;
  wire [12:0] n1843;
  wire n1845;
  wire n1846;
  wire [7:0] n1847;
  wire [7:0] n1848;
  wire [7:0] n1850;
  wire n1851;
  wire [7:0] n1852;
  wire [7:0] n1854;
  wire [7:0] n1855;
  wire n1857;
  wire n1859;
  wire [1:0] n1861;
  wire n1863;
  wire n1865;
  wire n1867;
  wire n1869;
  wire n1871;
  wire n1872;
  wire n1874;
  wire n1875;
  wire n1876;
  wire [31:0] n1877;
  wire n1879;
  wire [31:0] n1880;
  wire [31:0] n1882;
  wire [6:0] n1883;
  wire [6:0] n1884;
  wire n1886;
  wire n1888;
  wire n1889;
  wire [31:0] n1890;
  wire n1892;
  wire [31:0] n1893;
  wire [31:0] n1895;
  wire [6:0] n1896;
  wire [6:0] n1897;
  wire n1898;
  wire n1899;
  wire [6:0] n1900;
  wire n1902;
  wire [1:0] n1905;
  wire n1907;
  wire [2:0] n1908;
  reg [1:0] n1911;
  reg [7:0] n1912;
  reg [6:0] n1913;
  reg [6:0] n1914;
  wire n1916;
  wire [31:0] n1917;
  wire [31:0] n1918;
  wire [31:0] n1920;
  wire n1921;
  wire n1923;
  wire n1924;
  wire n1925;
  wire [1:0] n1926;
  wire [7:0] n1927;
  wire [6:0] n1928;
  wire [6:0] n1929;
  wire n1931;
  wire [31:0] n1933;
  wire [31:0] n1935;
  wire [31:0] n1937;
  wire [31:0] n1938;
  wire [31:0] n1939;
  wire n1940;
  wire [30:0] n1941;
  wire [31:0] n1943;
  wire [31:0] n1945;
  wire [30:0] n1946;
  wire [31:0] n1948;
  wire [31:0] n1949;
  wire n1950;
  wire [30:0] n1951;
  wire [31:0] n1953;
  wire [31:0] n1955;
  wire [30:0] n1956;
  wire [31:0] n1958;
  wire [31:0] n1959;
  wire n1960;
  wire [30:0] n1961;
  wire [31:0] n1963;
  wire [31:0] n1965;
  wire [30:0] n1966;
  wire [31:0] n1968;
  wire [31:0] n1969;
  wire n1970;
  wire [30:0] n1971;
  wire [31:0] n1973;
  wire [31:0] n1975;
  wire [30:0] n1976;
  wire [31:0] n1978;
  wire [31:0] n1979;
  wire n1980;
  wire [30:0] n1981;
  wire [31:0] n1983;
  wire [31:0] n1985;
  wire [30:0] n1986;
  wire [31:0] n1988;
  wire [31:0] n1989;
  wire n1990;
  wire [30:0] n1991;
  wire [31:0] n1993;
  wire [31:0] n1995;
  wire [30:0] n1996;
  wire [31:0] n1998;
  wire [31:0] n1999;
  wire n2000;
  wire [30:0] n2001;
  wire [31:0] n2003;
  wire [31:0] n2005;
  wire [30:0] n2006;
  wire [31:0] n2008;
  wire [31:0] n2009;
  wire n2010;
  wire [30:0] n2011;
  wire [31:0] n2013;
  wire [31:0] n2015;
  wire [30:0] n2016;
  wire [31:0] n2018;
  wire [31:0] n2019;
  wire n2049;
  wire n2051;
  wire [31:0] n2052;
  wire n2054;
  wire [31:0] n2055;
  wire [31:0] n2057;
  wire [1:0] n2058;
  wire n2060;
  wire n2062;
  wire n2063;
  wire [2:0] n2064;
  wire n2066;
  wire [31:0] n2067;
  wire [31:0] n2069;
  wire [13:0] n2070;
  wire n2072;
  wire [31:0] n2073;
  wire [31:0] n2075;
  wire [13:0] n2076;
  wire [1:0] n2078;
  wire [13:0] n2079;
  wire [1:0] n2081;
  wire [13:0] n2082;
  wire [13:0] n2083;
  wire [1:0] n2084;
  wire n2085;
  wire [13:0] n2086;
  wire [1:0] n2087;
  wire [13:0] n2088;
  wire [13:0] n2089;
  wire n2091;
  wire n2093;
  wire n2094;
  wire n2096;
  wire n2097;
  wire n2099;
  wire n2101;
  wire [31:0] n2102;
  wire n2104;
  wire [31:0] n2105;
  wire n2107;
  wire n2108;
  wire n2109;
  wire [31:0] n2110;
  wire [31:0] n2111;
  wire n2112;
  wire n2113;
  wire n2115;
  wire n2116;
  wire n2117;
  wire [7:0] n2118;
  wire [7:0] n2119;
  wire [1:0] n2120;
  wire [13:0] n2121;
  wire [13:0] n2122;
  wire n2123;
  wire n2127;
  wire [7:0] n2129;
  wire [7:0] n2130;
  wire [1:0] n2132;
  wire [13:0] n2134;
  wire [13:0] n2136;
  wire n2138;
  wire n2164;
  wire [7:0] n2166;
  wire [7:0] n2168;
  wire n2170;
  wire n2172;
  wire [7:0] n2173;
  wire n2175;
  wire [7:0] n2176;
  wire n2178;
  wire [3:0] n2179;
  wire n2181;
  wire n2183;
  wire n2185;
  wire n2186;
  wire n2188;
  wire n2189;
  wire n2190;
  wire n2192;
  wire n2193;
  wire n2194;
  wire n2195;
  wire n2197;
  wire n2198;
  wire n2200;
  wire [7:0] n2208;
  reg [7:0] n2209;
  wire [15:0] n2210;
  reg [15:0] n2211;
  wire n2212;
  reg n2213;
  wire [1:0] n2214;
  reg [1:0] n2215;
  wire [7:0] n2216;
  reg [7:0] n2217;
  wire [6:0] n2218;
  reg [6:0] n2219;
  wire [6:0] n2220;
  reg [6:0] n2221;
  wire n2222;
  reg n2223;
  wire [7:0] n2224;
  reg [7:0] n2225;
  wire [7:0] n2226;
  reg [7:0] n2227;
  wire [1:0] n2228;
  reg [1:0] n2229;
  wire [13:0] n2230;
  reg [13:0] n2231;
  wire [13:0] n2232;
  reg [13:0] n2233;
  wire n2234;
  reg n2235;
  wire [7:0] n2236;
  reg [7:0] n2237;
  wire [7:0] n2238;
  reg [7:0] n2239;
  wire n2240;
  reg n2241;
  wire [9:0] n2242;
  reg [9:0] n2243;
  wire n2244;
  reg n2245;
  wire [31:0] n2246;
  reg [31:0] n2247;
  reg n2248;
  reg n2249;
  reg n2250;
  reg n2251;
  reg n2252;
  reg [1:0] n2253;
  reg n2254;
  reg n2255;
  reg [15:0] n2256;
  wire [7:0] n2257;
  reg [7:0] n2258;
  wire [7:0] n2259;
  reg [7:0] n2260;
  wire [7:0] n2263; // mem_rd
  wire n2264;
  wire n2265;
  wire n2266;
  wire n2267;
  wire n2268;
  wire n2269;
  wire n2270;
  wire n2271;
  wire n2272;
  wire n2273;
  wire n2274;
  wire n2275;
  wire n2276;
  wire n2277;
  wire n2278;
  wire n2279;
  wire n2280;
  wire n2281;
  wire n2282;
  wire n2283;
  wire n2284;
  wire n2285;
  wire n2286;
  wire n2287;
  wire n2288;
  wire n2289;
  wire n2290;
  wire n2291;
  wire n2292;
  wire n2293;
  wire n2294;
  wire n2295;
  wire n2296;
  wire n2297;
  wire n2298;
  wire n2299;
  wire n2300;
  wire n2301;
  wire n2302;
  wire n2303;
  wire n2304;
  wire n2305;
  wire n2306;
  wire n2307;
  wire n2308;
  wire n2309;
  wire [9:0] n2310;
  wire n2311;
  wire n2312;
  wire n2313;
  wire n2314;
  wire n2315;
  wire n2316;
  wire n2317;
  wire n2318;
  wire n2319;
  wire n2320;
  wire n2321;
  wire n2322;
  wire n2323;
  wire n2324;
  wire n2325;
  wire n2326;
  wire n2327;
  wire n2328;
  wire n2329;
  wire n2330;
  wire n2331;
  wire n2332;
  wire n2333;
  wire n2334;
  wire n2335;
  wire n2336;
  wire n2337;
  wire n2338;
  wire n2339;
  wire n2340;
  wire n2341;
  wire n2342;
  wire n2343;
  wire n2344;
  wire n2345;
  wire n2346;
  wire n2347;
  wire n2348;
  wire n2349;
  wire n2350;
  wire n2351;
  wire n2352;
  wire n2353;
  wire n2354;
  wire n2355;
  wire n2356;
  wire [9:0] n2357;
  assign mapper_manual_force_o = mapper_manual_force; //(module output)
  assign sega_mapper_write_seen_o = sega_mapper_write_seen; //(module output)
  assign rom_size_pages_o = rom_size_pages; //(module output)
  assign rom_crc32_o = rom_crc32; //(module output)
  assign detect_zemina_static_o = detect_zemina_static; //(module output)
  assign detect_codies_static_o = detect_codies_static; //(module output)
  assign detect_castle_o = n1156; //(module output)
  assign detect_dahjee_a_o = detect_dahjee_a; //(module output)
  assign detect_linear_o = detect_linear; //(module output)
  assign detect_wonderkid_o = detect_wonderkid; //(module output)
  assign detect_sega_locked_o = detect_sega_locked; //(module output)
  assign mapper_janggun_o = mapper_janggun; //(module output)
  assign mapper_castle_o = mapper_castle; //(module output)
  assign mapper_nemesis_auto_o = mapper_nemesis_auto; //(module output)
  assign mapper_wonderkid_o = mapper_wonderkid; //(module output)
  assign mapper_linear_o = mapper_linear; //(module output)
  assign mapper_sega_locked_o = mapper_sega_locked; //(module output)
  assign mapper_dahjee_a_o = mapper_dahjee_a; //(module output)
  assign mapper_eeprom_o = mapper_eeprom; //(module output)
  assign use_zem_o = use_zem; //(module output)
  // upstream/rtl/mapper_detect:61
  assign rom_size_pages = n2209;
  // upstream/rtl/mapper_detect:64
  assign rom_crc16_run = n2211;
  // upstream/rtl/mapper_detect:68
  assign detect_zemina_static = n2213;
  // upstream/rtl/mapper_detect:69
  assign zem_scan_state = n2215;
  // upstream/rtl/mapper_detect:70
  assign zem_scan_lo = n2217;
  // upstream/rtl/mapper_detect:71
  assign zem_count_0002 = n2219;
  // upstream/rtl/mapper_detect:72
  assign zem_count_ffff = n2221;
  // upstream/rtl/mapper_detect:75
  assign detect_dahjee_static = n2223;
  // upstream/rtl/mapper_detect:76
  assign dahjee_prev2 = n2225;
  // upstream/rtl/mapper_detect:76
  assign dahjee_prev1 = n2227;
  // upstream/rtl/mapper_detect:77
  assign dahjee_skip = n2229;
  // upstream/rtl/mapper_detect:79
  assign dahjee_count_23 = n2231;
  // upstream/rtl/mapper_detect:79
  assign dahjee_count_def = n2233;
  // upstream/rtl/mapper_detect:80
  assign dahjee_region_ff = n2235;
  // upstream/rtl/mapper_detect:84
  assign codies_byte_fe0 = n2237;
  // upstream/rtl/mapper_detect:85
  assign codies_byte_fe3 = n2239;
  // upstream/rtl/mapper_detect:86
  assign detect_codies_static = n2241;
  // upstream/rtl/mapper_detect:91
  assign castle_signature_match = n2243;
  // upstream/rtl/mapper_detect:92
  assign detect_castle_static = n2245;
  // upstream/rtl/mapper_detect:96
  assign rom_crc32 = n2247;
  // upstream/rtl/mapper_detect:99
  assign detect_castle = n2248;
  // upstream/rtl/mapper_detect:100
  assign detect_dahjee_a = n2249;
  // upstream/rtl/mapper_detect:101
  assign detect_linear = n2250;
  // upstream/rtl/mapper_detect:102
  assign detect_wonderkid = n2251;
  // upstream/rtl/mapper_detect:103
  assign detect_sega_locked = n2252;
  // upstream/rtl/mapper_detect:104
  assign wonderkid_write_count = n2253;
  // upstream/rtl/mapper_detect:105
  assign bank_write_seen = n2254;
  // upstream/rtl/mapper_detect:106
  assign sega_mapper_write_seen = n2255;
  // upstream/rtl/mapper_detect:107
  assign mapper_detect_ticks = n2256;
  // upstream/rtl/mapper_detect:109
  assign rom_page0_byte0 = n2258;
  // upstream/rtl/mapper_detect:110
  assign rom_page0_byte1 = n2260;
  // upstream/rtl/mapper_detect:111
  assign mapper_nemesis_auto = n1185; // (signal)
  // upstream/rtl/mapper_detect:112
  assign use_zem = n1293; // (signal)
  // upstream/rtl/mapper_detect:113
  assign mapper_eeprom = n1290;
  // upstream/rtl/mapper_detect:114
  assign mapper_manual_force = n1161; // (signal)
  // upstream/rtl/mapper_detect:115
  assign mapper_castle = n1176;
  // upstream/rtl/mapper_detect:116
  assign mapper_wonderkid = n1195; // (signal)
  // upstream/rtl/mapper_detect:117
  assign mapper_linear = n1198; // (signal)
  // upstream/rtl/mapper_detect:118
  assign mapper_sega_locked = n1211;
  // upstream/rtl/mapper_detect:119
  assign mapper_dahjee_a = n1214; // (signal)
  // upstream/rtl/mapper_detect:120
  assign mapper_janggun = n1169;
  // upstream/rtl/mapper_detect:153
  assign n1156 = detect_castle | mapper_castle;
  // upstream/rtl/mapper_detect:168
  assign n1157 = mapper_lock | mapper_codies_force;
  // upstream/rtl/mapper_detect:168
  assign n1158 = n1157 | mapper_dahjee_a_force;
  // upstream/rtl/mapper_detect:168
  assign n1159 = n1158 | mapper_linear_force;
  // upstream/rtl/mapper_detect:169
  assign n1160 = n1159 | mapper_zemina_force;
  // upstream/rtl/mapper_detect:169
  assign n1161 = n1160 | mapper_evolution;
  // upstream/rtl/mapper_detect:173
  assign n1163 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:173
  assign n1165 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:173
  assign n1167 = n1165 == 32'b00011001001010010100100111010101;
  // upstream/rtl/mapper_detect:173
  assign n1168 = n1167 & n1163;
  // upstream/rtl/mapper_detect:173
  assign n1169 = n1168 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:176
  assign n1172 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:176
  assign n1173 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:176
  assign n1174 = n1173 & n1172;
  // upstream/rtl/mapper_detect:176
  assign n1175 = detect_castle_static & n1174;
  // upstream/rtl/mapper_detect:176
  assign n1176 = n1175 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:186
  assign n1179 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:186
  assign n1180 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:186
  assign n1181 = n1180 & n1179;
  // upstream/rtl/mapper_detect:187
  assign n1183 = rom_crc16_run == 16'b1110111000000101;
  // upstream/rtl/mapper_detect:186
  assign n1184 = n1183 & n1181;
  // upstream/rtl/mapper_detect:186
  assign n1185 = n1184 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:190
  assign n1188 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:190
  assign n1189 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:190
  assign n1190 = n1189 & n1188;
  // upstream/rtl/mapper_detect:191
  assign n1192 = rom_crc16_run == 16'b1000011000010011;
  // upstream/rtl/mapper_detect:191
  assign n1193 = detect_wonderkid | n1192;
  // upstream/rtl/mapper_detect:190
  assign n1194 = n1193 & n1190;
  // upstream/rtl/mapper_detect:190
  assign n1195 = n1194 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:201
  assign n1198 = mapper_linear_force ? 1'b1 : n1204;
  // upstream/rtl/mapper_detect:202
  assign n1200 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:202
  assign n1201 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:202
  assign n1202 = n1201 & n1200;
  // upstream/rtl/mapper_detect:202
  assign n1203 = detect_linear & n1202;
  // upstream/rtl/mapper_detect:201
  assign n1204 = n1203 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:213
  assign n1207 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:213
  assign n1208 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:213
  assign n1209 = n1208 & n1207;
  // upstream/rtl/mapper_detect:213
  assign n1210 = detect_sega_locked & n1209;
  // upstream/rtl/mapper_detect:213
  assign n1211 = n1210 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:221
  assign n1214 = mapper_dahjee_a_force ? 1'b1 : n1223;
  // upstream/rtl/mapper_detect:222
  assign n1216 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:222
  assign n1217 = ~mapper_janggun;
  // upstream/rtl/mapper_detect:222
  assign n1218 = n1217 & n1216;
  // upstream/rtl/mapper_detect:223
  assign n1219 = ~gg;
  // upstream/rtl/mapper_detect:223
  assign n1220 = detect_dahjee_static & n1219;
  // upstream/rtl/mapper_detect:223
  assign n1221 = detect_dahjee_a | n1220;
  // upstream/rtl/mapper_detect:222
  assign n1222 = n1221 & n1218;
  // upstream/rtl/mapper_detect:221
  assign n1223 = n1222 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:241
  assign n1227 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:241
  assign n1229 = n1227 == 32'b00000101011011001010111001110100;
  // upstream/rtl/mapper_detect:242
  assign n1231 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:242
  assign n1233 = n1231 == 32'b00101101101010001110100101000011;
  // upstream/rtl/mapper_detect:241
  assign n1234 = n1229 | n1233;
  // upstream/rtl/mapper_detect:243
  assign n1236 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:243
  assign n1238 = n1236 == 32'b10100001101000011001000100110101;
  // upstream/rtl/mapper_detect:242
  assign n1239 = n1234 | n1238;
  // upstream/rtl/mapper_detect:244
  assign n1241 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:244
  assign n1243 = n1241 == 32'b00110110111010111100110101101101;
  // upstream/rtl/mapper_detect:243
  assign n1244 = n1239 | n1243;
  // upstream/rtl/mapper_detect:245
  assign n1246 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:245
  assign n1248 = n1246 == 32'b00111101100011010000110111010110;
  // upstream/rtl/mapper_detect:244
  assign n1249 = n1244 | n1248;
  // upstream/rtl/mapper_detect:246
  assign n1251 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:246
  assign n1253 = n1251 == 32'b10111011001110001100111111010111;
  // upstream/rtl/mapper_detect:245
  assign n1254 = n1249 | n1253;
  // upstream/rtl/mapper_detect:247
  assign n1256 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:247
  assign n1258 = n1256 == 32'b01010111100010101000101000111000;
  // upstream/rtl/mapper_detect:246
  assign n1259 = n1254 | n1258;
  // upstream/rtl/mapper_detect:248
  assign n1261 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:248
  assign n1263 = n1261 == 32'b01001001011001010001010110100110;
  // upstream/rtl/mapper_detect:247
  assign n1264 = n1259 | n1263;
  // upstream/rtl/mapper_detect:249
  assign n1266 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:249
  assign n1268 = n1266 == 32'b01000001000011110001110010100000;
  // upstream/rtl/mapper_detect:248
  assign n1269 = n1264 | n1268;
  // upstream/rtl/mapper_detect:250
  assign n1271 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:250
  assign n1273 = n1271 == 32'b01011111011111001100101001011111;
  // upstream/rtl/mapper_detect:249
  assign n1274 = n1269 | n1273;
  // upstream/rtl/mapper_detect:251
  assign n1276 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:251
  assign n1278 = n1276 == 32'b01100000011100111100110101011001;
  // upstream/rtl/mapper_detect:250
  assign n1279 = n1274 | n1278;
  // upstream/rtl/mapper_detect:252
  assign n1281 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:252
  assign n1283 = n1281 == 32'b01000001100100001010110110010111;
  // upstream/rtl/mapper_detect:251
  assign n1284 = n1279 | n1283;
  // upstream/rtl/mapper_detect:253
  assign n1286 = rom_crc32 ^ 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:253
  assign n1288 = n1286 == 32'b11110001100110000111110111100110;
  // upstream/rtl/mapper_detect:252
  assign n1289 = n1284 | n1288;
  // upstream/rtl/mapper_detect:241
  assign n1290 = n1289 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:260
  assign n1293 = mapper_zemina_force ? 1'b1 : n1295;
  // upstream/rtl/mapper_detect:260
  assign n1295 = mapper_manual_force ? 1'b0 : n1297;
  // upstream/rtl/mapper_detect:261
  assign n1297 = mapper_janggun ? 1'b0 : n1299;
  // upstream/rtl/mapper_detect:262
  assign n1299 = mapper_wonderkid ? 1'b0 : n1303;
  // upstream/rtl/mapper_detect:264
  assign n1301 = mapper_codies | detect_codies_static;
  // upstream/rtl/mapper_detect:264
  assign n1302 = n1301 | mapper_codies_force;
  // upstream/rtl/mapper_detect:263
  assign n1303 = n1302 ? 1'b0 : n1305;
  // upstream/rtl/mapper_detect:264
  assign n1305 = mapper_nemesis_auto ? 1'b1 : n1312;
  // upstream/rtl/mapper_detect:267
  assign n1308 = $unsigned(rom_size_pages) > $unsigned(8'b00001000);
  // upstream/rtl/mapper_detect:267
  assign n1309 = n1308 & detect_zemina_static;
  // upstream/rtl/mapper_detect:268
  assign n1310 = ~gg;
  // upstream/rtl/mapper_detect:268
  assign n1311 = n1310 & n1309;
  // upstream/rtl/mapper_detect:265
  assign n1312 = n1311 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:275
  assign n1317 = ~reset_n;
  // upstream/rtl/mapper_detect:287
  assign n1318 = evolution_ss_in[31:16]; // extract
  // upstream/rtl/mapper_detect:287
  assign n1320 = n1318 == 16'b1110000100110010;
  // upstream/rtl/mapper_detect:286
  assign n1321 = n1320 & mapper_evolution;
  // upstream/rtl/mapper_detect:296
  assign n1322 = mapper_in[61]; // extract
  // upstream/rtl/mapper_detect:297
  assign n1323 = mapper_in[62]; // extract
  // upstream/rtl/mapper_detect:298
  assign n1324 = mapper_in[63]; // extract
  // upstream/rtl/mapper_detect:299
  assign n1325 = mapper_in[48]; // extract
  // upstream/rtl/mapper_detect:300
  assign n1326 = mapper_in[49]; // extract
  // upstream/rtl/mapper_detect:286
  assign n1328 = n1321 ? 1'b0 : n1322;
  // upstream/rtl/mapper_detect:286
  assign n1330 = n1321 ? 1'b0 : n1325;
  // upstream/rtl/mapper_detect:286
  assign n1332 = n1321 ? 1'b0 : n1324;
  // upstream/rtl/mapper_detect:286
  assign n1334 = n1321 ? 1'b0 : n1323;
  // upstream/rtl/mapper_detect:286
  assign n1336 = n1321 ? 1'b0 : n1326;
  // upstream/rtl/mapper_detect:307
  assign n1337 = ~bootloader_n;
  // upstream/rtl/mapper_detect:318
  assign n1338 = ~ss_freeze;
  // upstream/rtl/mapper_detect:318
  assign n1340 = mapper_detect_ticks != 16'b1111111111111111;
  // upstream/rtl/mapper_detect:318
  assign n1341 = n1340 & n1338;
  // upstream/rtl/mapper_detect:319
  assign n1343 = mapper_detect_ticks + 16'b0000000000000001;
  // upstream/rtl/mapper_detect:318
  assign n1344 = n1341 ? n1343 : mapper_detect_ticks;
  // upstream/rtl/mapper_detect:307
  assign n1346 = n1337 ? 1'b0 : detect_castle;
  // upstream/rtl/mapper_detect:307
  assign n1348 = n1337 ? 1'b0 : detect_dahjee_a;
  // upstream/rtl/mapper_detect:307
  assign n1350 = n1337 ? 1'b0 : detect_linear;
  // upstream/rtl/mapper_detect:307
  assign n1352 = n1337 ? 1'b0 : detect_wonderkid;
  // upstream/rtl/mapper_detect:307
  assign n1354 = n1337 ? 1'b0 : detect_sega_locked;
  // upstream/rtl/mapper_detect:307
  assign n1356 = n1337 ? 2'b00 : wonderkid_write_count;
  // upstream/rtl/mapper_detect:307
  assign n1358 = n1337 ? 1'b0 : bank_write_seen;
  // upstream/rtl/mapper_detect:307
  assign n1360 = n1337 ? 1'b0 : sega_mapper_write_seen;
  // upstream/rtl/mapper_detect:307
  assign n1362 = n1337 ? 16'b0000000000000000 : n1344;
  // upstream/rtl/mapper_detect:322
  assign n1363 = ~ss_freeze;
  // upstream/rtl/mapper_detect:322
  assign n1364 = bootloader_n & n1363;
  // upstream/rtl/mapper_detect:322
  assign n1365 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:322
  assign n1366 = n1365 & n1364;
  // upstream/rtl/mapper_detect:322
  assign n1368 = $unsigned(mapper_detect_ticks) < $unsigned(16'b1111111111111111);
  // upstream/rtl/mapper_detect:322
  assign n1369 = n1368 & n1366;
  // upstream/rtl/mapper_detect:323
  assign n1370 = ~wr_n;
  // upstream/rtl/mapper_detect:323
  assign n1371 = ~mreq_n;
  // upstream/rtl/mapper_detect:323
  assign n1372 = n1371 & n1370;
  // upstream/rtl/mapper_detect:325
  assign n1374 = a == 16'b1000000000000000;
  // upstream/rtl/mapper_detect:325
  assign n1375 = ~mapper_4pak;
  // upstream/rtl/mapper_detect:325
  assign n1376 = n1375 & n1374;
  // upstream/rtl/mapper_detect:325
  assign n1377 = ~mapper_codies;
  // upstream/rtl/mapper_detect:325
  assign n1378 = n1377 & n1376;
  // upstream/rtl/mapper_detect:325
  assign n1379 = ~mapper_castle;
  // upstream/rtl/mapper_detect:325
  assign n1380 = n1379 & n1378;
  // upstream/rtl/mapper_detect:325
  assign n1381 = ~detect_dahjee_a;
  // upstream/rtl/mapper_detect:325
  assign n1382 = n1381 & n1380;
  // upstream/rtl/mapper_detect:325
  assign n1383 = ~sega_mapper_write_seen;
  // upstream/rtl/mapper_detect:325
  assign n1384 = n1383 & n1382;
  // upstream/rtl/mapper_detect:326
  assign n1385 = {30'b0, wonderkid_write_count};  // uext
  // upstream/rtl/mapper_detect:326
  assign n1387 = $signed(n1385) < $signed(32'b00000000000000000000000000000010);
  // upstream/rtl/mapper_detect:327
  assign n1388 = {30'b0, wonderkid_write_count};  // uext
  // upstream/rtl/mapper_detect:327
  assign n1390 = n1388 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:327
  assign n1391 = n1390[1:0];  // trunc
  // upstream/rtl/mapper_detect:325
  assign n1392 = n1405 ? n1391 : n1356;
  // upstream/rtl/mapper_detect:329
  assign n1393 = {30'b0, wonderkid_write_count};  // uext
  // upstream/rtl/mapper_detect:329
  assign n1395 = n1393 == 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:331
  assign n1397 = rom_page0_byte0 == 8'b01000001;
  // upstream/rtl/mapper_detect:331
  assign n1399 = rom_page0_byte1 == 8'b01000010;
  // upstream/rtl/mapper_detect:331
  assign n1400 = n1399 & n1397;
  // upstream/rtl/mapper_detect:322
  assign n1402 = n1452 ? 1'b1 : n1352;
  // upstream/rtl/mapper_detect:329
  assign n1403 = n1400 & n1395;
  // upstream/rtl/mapper_detect:325
  assign n1404 = n1403 & n1384;
  // upstream/rtl/mapper_detect:325
  assign n1405 = n1387 & n1384;
  // upstream/rtl/mapper_detect:337
  assign n1407 = a == 16'b0100000000000000;
  // upstream/rtl/mapper_detect:337
  assign n1409 = a == 16'b1000000000000000;
  // upstream/rtl/mapper_detect:337
  assign n1410 = n1407 | n1409;
  // upstream/rtl/mapper_detect:337
  assign n1412 = a == 16'b1010000000000000;
  // upstream/rtl/mapper_detect:337
  assign n1413 = n1410 | n1412;
  // upstream/rtl/mapper_detect:337
  assign n1415 = a == 16'b0011111111111110;
  // upstream/rtl/mapper_detect:337
  assign n1416 = n1413 | n1415;
  // upstream/rtl/mapper_detect:337
  assign n1418 = a == 16'b0111111111111111;
  // upstream/rtl/mapper_detect:337
  assign n1419 = n1416 | n1418;
  // upstream/rtl/mapper_detect:337
  assign n1421 = a == 16'b1011111111111111;
  // upstream/rtl/mapper_detect:337
  assign n1422 = n1419 | n1421;
  // upstream/rtl/mapper_detect:337
  assign n1423 = a[15:2]; // extract
  // upstream/rtl/mapper_detect:337
  assign n1425 = n1423 == 14'b11111111111111;
  // upstream/rtl/mapper_detect:337
  assign n1426 = n1422 | n1425;
  // upstream/rtl/mapper_detect:322
  assign n1428 = n1454 ? 1'b1 : n1358;
  // upstream/rtl/mapper_detect:340
  assign n1429 = a[15:2]; // extract
  // upstream/rtl/mapper_detect:340
  assign n1431 = n1429 == 14'b11111111111111;
  // upstream/rtl/mapper_detect:322
  assign n1433 = n1455 ? 1'b1 : n1360;
  // upstream/rtl/mapper_detect:344
  assign n1434 = a[15:2]; // extract
  // upstream/rtl/mapper_detect:344
  assign n1436 = n1434 == 14'b11111111111111;
  // upstream/rtl/mapper_detect:344
  assign n1438 = a == 16'b0011111111111110;
  // upstream/rtl/mapper_detect:344
  assign n1439 = n1436 | n1438;
  // upstream/rtl/mapper_detect:344
  assign n1441 = a == 16'b0111111111111111;
  // upstream/rtl/mapper_detect:344
  assign n1442 = n1439 | n1441;
  // upstream/rtl/mapper_detect:344
  assign n1444 = a == 16'b1011111111111111;
  // upstream/rtl/mapper_detect:344
  assign n1445 = n1442 | n1444;
  // upstream/rtl/mapper_detect:344
  assign n1447 = n1445 ? 2'b00 : n1392;
  // upstream/rtl/mapper_detect:323
  assign n1448 = n1404 & n1372;
  // upstream/rtl/mapper_detect:322
  assign n1449 = n1453 ? n1447 : n1356;
  // upstream/rtl/mapper_detect:323
  assign n1450 = n1426 & n1372;
  // upstream/rtl/mapper_detect:323
  assign n1451 = n1431 & n1372;
  // upstream/rtl/mapper_detect:322
  assign n1452 = n1448 & n1369;
  // upstream/rtl/mapper_detect:322
  assign n1453 = n1372 & n1369;
  // upstream/rtl/mapper_detect:322
  assign n1454 = n1450 & n1369;
  // upstream/rtl/mapper_detect:322
  assign n1455 = n1451 & n1369;
  // upstream/rtl/mapper_detect:354
  assign n1456 = ~gg;
  // upstream/rtl/mapper_detect:354
  assign n1457 = ~ss_freeze;
  // upstream/rtl/mapper_detect:354
  assign n1458 = n1457 & n1456;
  // upstream/rtl/mapper_detect:354
  assign n1459 = bootloader_n & n1458;
  // upstream/rtl/mapper_detect:354
  assign n1460 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:354
  assign n1461 = n1460 & n1459;
  // upstream/rtl/mapper_detect:354
  assign n1462 = ~wr_n;
  // upstream/rtl/mapper_detect:354
  assign n1463 = n1462 & n1461;
  // upstream/rtl/mapper_detect:354
  assign n1464 = ~mreq_n;
  // upstream/rtl/mapper_detect:354
  assign n1465 = n1464 & n1463;
  // upstream/rtl/mapper_detect:354
  assign n1466 = ~sega_mapper_write_seen;
  // upstream/rtl/mapper_detect:354
  assign n1467 = n1466 & n1465;
  // upstream/rtl/mapper_detect:355
  assign n1469 = rom_page0_byte0 == 8'b01000001;
  // upstream/rtl/mapper_detect:355
  assign n1471 = rom_page0_byte1 == 8'b01000010;
  // upstream/rtl/mapper_detect:355
  assign n1472 = n1471 & n1469;
  // upstream/rtl/mapper_detect:355
  assign n1473 = a[15:13]; // extract
  // upstream/rtl/mapper_detect:355
  assign n1475 = n1473 == 3'b001;
  // upstream/rtl/mapper_detect:355
  assign n1476 = n1475 & n1472;
  // upstream/rtl/mapper_detect:355
  assign n1478 = a != 16'b0011111111111110;
  // upstream/rtl/mapper_detect:355
  assign n1479 = n1478 & n1476;
  // upstream/rtl/mapper_detect:354
  assign n1481 = n1482 ? 1'b1 : n1348;
  // upstream/rtl/mapper_detect:354
  assign n1482 = n1479 & n1467;
  // upstream/rtl/mapper_detect:361
  assign n1483 = ~mapper_manual_force;
  // upstream/rtl/mapper_detect:361
  assign n1485 = mapper_detect_ticks == 16'b1111111111111110;
  // upstream/rtl/mapper_detect:361
  assign n1486 = n1485 & n1483;
  // upstream/rtl/mapper_detect:363
  assign n1488 = rom_size_pages == 8'b00000100;
  // upstream/rtl/mapper_detect:363
  assign n1489 = ~bank_write_seen;
  // upstream/rtl/mapper_detect:363
  assign n1490 = n1489 & n1488;
  // upstream/rtl/mapper_detect:361
  assign n1492 = n1499 ? 1'b1 : n1350;
  // upstream/rtl/mapper_detect:371
  assign n1494 = rom_size_pages == 8'b00000110;
  // upstream/rtl/mapper_detect:371
  assign n1495 = ~bank_write_seen;
  // upstream/rtl/mapper_detect:371
  assign n1496 = n1495 & n1494;
  // upstream/rtl/mapper_detect:361
  assign n1498 = n1500 ? 1'b1 : n1354;
  // upstream/rtl/mapper_detect:361
  assign n1499 = n1490 & n1486;
  // upstream/rtl/mapper_detect:361
  assign n1500 = n1496 & n1486;
  // upstream/rtl/mapper_detect:285
  assign n1501 = mapper_set ? n1328 : n1346;
  // upstream/rtl/mapper_detect:285
  assign n1502 = mapper_set ? n1330 : n1481;
  // upstream/rtl/mapper_detect:285
  assign n1503 = mapper_set ? n1332 : n1492;
  // upstream/rtl/mapper_detect:285
  assign n1504 = mapper_set ? n1334 : n1402;
  // upstream/rtl/mapper_detect:285
  assign n1505 = mapper_set ? n1336 : n1498;
  // upstream/rtl/mapper_detect:285
  assign n1507 = mapper_set ? 2'b00 : n1449;
  // upstream/rtl/mapper_detect:285
  assign n1509 = mapper_set ? 1'b0 : n1428;
  // upstream/rtl/mapper_detect:285
  assign n1511 = mapper_set ? 1'b0 : n1433;
  // upstream/rtl/mapper_detect:285
  assign n1513 = mapper_set ? 16'b1111111111111111 : n1362;
  // upstream/rtl/mapper_detect:275
  assign n1515 = n1317 ? 1'b0 : n1501;
  // upstream/rtl/mapper_detect:275
  assign n1517 = n1317 ? 1'b0 : n1502;
  // upstream/rtl/mapper_detect:275
  assign n1519 = n1317 ? 1'b0 : n1503;
  // upstream/rtl/mapper_detect:275
  assign n1521 = n1317 ? 1'b0 : n1504;
  // upstream/rtl/mapper_detect:275
  assign n1523 = n1317 ? 1'b0 : n1505;
  // upstream/rtl/mapper_detect:275
  assign n1525 = n1317 ? 2'b00 : n1507;
  // upstream/rtl/mapper_detect:275
  assign n1527 = n1317 ? 1'b0 : n1509;
  // upstream/rtl/mapper_detect:275
  assign n1529 = n1317 ? 1'b0 : n1511;
  // upstream/rtl/mapper_detect:275
  assign n1531 = n1317 ? 16'b0000000000000000 : n1513;
  // upstream/rtl/mapper_detect:387
  assign n1548 = romad == 25'b0000000000000000000000000;
  // upstream/rtl/mapper_detect:390
  assign n1550 = $unsigned(romad) >= $unsigned(25'b0000000000001110011000011);
  // upstream/rtl/mapper_detect:390
  assign n1552 = $unsigned(romad) <= $unsigned(25'b0000000000001110011001100);
  // upstream/rtl/mapper_detect:390
  assign n1553 = n1552 & n1550;
  // upstream/rtl/mapper_detect:391
  assign n1554 = {6'b0, romad};  // uext
  // upstream/rtl/mapper_detect:391
  assign n1555 = {1'b0, n1554};  // uext
  // upstream/rtl/mapper_detect:391
  assign n1557 = n1555 - 32'b00000000000000000001110011000011;
  // upstream/rtl/mapper_detect:391
  assign n1558 = n1557[3:0];  // trunc
  // upstream/rtl/mapper_detect:394
  assign n1567 = romdt == n2263;
  // upstream/rtl/mapper_detect:394
  assign n1571 = n1567 ? n2357 : n2310;
  // upstream/rtl/mapper_detect:399
  assign n1573 = n1571 == 10'b1111111111;
  // upstream/rtl/mapper_detect:399
  assign n1576 = n1573 ? 1'b1 : 1'b0;
  // upstream/rtl/mapper_detect:390
  assign n1578 = n1553 ? n1571 : castle_signature_match;
  // upstream/rtl/mapper_detect:390
  assign n1579 = n1553 ? n1576 : detect_castle_static;
  // upstream/rtl/mapper_detect:387
  assign n1583 = n1548 ? 10'b0000000000 : n1578;
  // upstream/rtl/mapper_detect:387
  assign n1585 = n1548 ? 1'b0 : n1579;
  // upstream/rtl/mapper_detect:417
  assign n1602 = romad == 25'b0000000000000000000000000;
  // upstream/rtl/mapper_detect:417
  assign n1604 = n1602 ? 8'b00000000 : rom_size_pages;
  // upstream/rtl/mapper_detect:417
  assign n1606 = n1602 ? 1'b0 : detect_zemina_static;
  // upstream/rtl/mapper_detect:417
  assign n1608 = n1602 ? 2'b00 : zem_scan_state;
  // upstream/rtl/mapper_detect:417
  assign n1610 = n1602 ? 8'b00000000 : zem_scan_lo;
  // upstream/rtl/mapper_detect:417
  assign n1612 = n1602 ? 7'b0000000 : zem_count_0002;
  // upstream/rtl/mapper_detect:417
  assign n1614 = n1602 ? 7'b0000000 : zem_count_ffff;
  // upstream/rtl/mapper_detect:417
  assign n1616 = n1602 ? 8'b11111111 : rom_page0_byte0;
  // upstream/rtl/mapper_detect:417
  assign n1618 = n1602 ? 8'b11111111 : rom_page0_byte1;
  // upstream/rtl/mapper_detect:431
  assign n1619 = romad[12:0]; // extract
  // upstream/rtl/mapper_detect:431
  assign n1621 = n1619 == 13'b0000000000000;
  // upstream/rtl/mapper_detect:132
  assign n1629 = n1628[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1630 = romdt[7]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1631 = n1629 ^ n1630;
  // upstream/rtl/mapper_detect:133
  assign n1633 = n1632[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1635 = {n1633, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1637 = n1635 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1639 = n1638[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1641 = {n1639, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1642 = n1631 ? n1637 : n1641;
  // upstream/rtl/mapper_detect:132
  assign n1644 = n1642[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1645 = romdt[6]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1646 = n1644 ^ n1645;
  // upstream/rtl/mapper_detect:133
  assign n1647 = n1642[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1649 = {n1647, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1651 = n1649 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1652 = n1642[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1654 = {n1652, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1655 = n1646 ? n1651 : n1654;
  // upstream/rtl/mapper_detect:132
  assign n1656 = n1655[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1657 = romdt[5]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1658 = n1656 ^ n1657;
  // upstream/rtl/mapper_detect:133
  assign n1659 = n1655[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1661 = {n1659, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1663 = n1661 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1664 = n1655[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1666 = {n1664, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1667 = n1658 ? n1663 : n1666;
  // upstream/rtl/mapper_detect:132
  assign n1668 = n1667[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1669 = romdt[4]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1670 = n1668 ^ n1669;
  // upstream/rtl/mapper_detect:133
  assign n1671 = n1667[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1673 = {n1671, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1675 = n1673 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1676 = n1667[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1678 = {n1676, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1679 = n1670 ? n1675 : n1678;
  // upstream/rtl/mapper_detect:132
  assign n1680 = n1679[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1681 = romdt[3]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1682 = n1680 ^ n1681;
  // upstream/rtl/mapper_detect:133
  assign n1683 = n1679[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1685 = {n1683, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1687 = n1685 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1688 = n1679[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1690 = {n1688, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1691 = n1682 ? n1687 : n1690;
  // upstream/rtl/mapper_detect:132
  assign n1692 = n1691[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1693 = romdt[2]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1694 = n1692 ^ n1693;
  // upstream/rtl/mapper_detect:133
  assign n1695 = n1691[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1697 = {n1695, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1699 = n1697 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1700 = n1691[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1702 = {n1700, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1703 = n1694 ? n1699 : n1702;
  // upstream/rtl/mapper_detect:132
  assign n1704 = n1703[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1705 = romdt[1]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1706 = n1704 ^ n1705;
  // upstream/rtl/mapper_detect:133
  assign n1707 = n1703[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1709 = {n1707, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1711 = n1709 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1712 = n1703[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1714 = {n1712, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1715 = n1706 ? n1711 : n1714;
  // upstream/rtl/mapper_detect:132
  assign n1716 = n1715[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1717 = romdt[0]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1718 = n1716 ^ n1717;
  // upstream/rtl/mapper_detect:133
  assign n1719 = n1715[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1721 = {n1719, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1723 = n1721 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1724 = n1715[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1726 = {n1724, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1727 = n1718 ? n1723 : n1726;
  // upstream/rtl/mapper_detect:132
  assign n1735 = rom_crc16_run[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1736 = romdt[7]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1737 = n1735 ^ n1736;
  // upstream/rtl/mapper_detect:133
  assign n1738 = rom_crc16_run[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1740 = {n1738, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1742 = n1740 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1743 = rom_crc16_run[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1745 = {n1743, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1746 = n1737 ? n1742 : n1745;
  // upstream/rtl/mapper_detect:132
  assign n1747 = n1746[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1748 = romdt[6]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1749 = n1747 ^ n1748;
  // upstream/rtl/mapper_detect:133
  assign n1750 = n1746[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1752 = {n1750, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1754 = n1752 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1755 = n1746[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1757 = {n1755, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1758 = n1749 ? n1754 : n1757;
  // upstream/rtl/mapper_detect:132
  assign n1759 = n1758[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1760 = romdt[5]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1761 = n1759 ^ n1760;
  // upstream/rtl/mapper_detect:133
  assign n1762 = n1758[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1764 = {n1762, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1766 = n1764 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1767 = n1758[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1769 = {n1767, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1770 = n1761 ? n1766 : n1769;
  // upstream/rtl/mapper_detect:132
  assign n1771 = n1770[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1772 = romdt[4]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1773 = n1771 ^ n1772;
  // upstream/rtl/mapper_detect:133
  assign n1774 = n1770[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1776 = {n1774, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1778 = n1776 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1779 = n1770[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1781 = {n1779, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1782 = n1773 ? n1778 : n1781;
  // upstream/rtl/mapper_detect:132
  assign n1783 = n1782[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1784 = romdt[3]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1785 = n1783 ^ n1784;
  // upstream/rtl/mapper_detect:133
  assign n1786 = n1782[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1788 = {n1786, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1790 = n1788 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1791 = n1782[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1793 = {n1791, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1794 = n1785 ? n1790 : n1793;
  // upstream/rtl/mapper_detect:132
  assign n1795 = n1794[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1796 = romdt[2]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1797 = n1795 ^ n1796;
  // upstream/rtl/mapper_detect:133
  assign n1798 = n1794[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1800 = {n1798, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1802 = n1800 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1803 = n1794[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1805 = {n1803, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1806 = n1797 ? n1802 : n1805;
  // upstream/rtl/mapper_detect:132
  assign n1807 = n1806[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1808 = romdt[1]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1809 = n1807 ^ n1808;
  // upstream/rtl/mapper_detect:133
  assign n1810 = n1806[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1812 = {n1810, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1814 = n1812 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1815 = n1806[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1817 = {n1815, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1818 = n1809 ? n1814 : n1817;
  // upstream/rtl/mapper_detect:132
  assign n1819 = n1818[15]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1820 = romdt[0]; // extract
  // upstream/rtl/mapper_detect:132
  assign n1821 = n1819 ^ n1820;
  // upstream/rtl/mapper_detect:133
  assign n1822 = n1818[14:0]; // extract
  // upstream/rtl/mapper_detect:133
  assign n1824 = {n1822, 1'b0};
  // upstream/rtl/mapper_detect:133
  assign n1826 = n1824 ^ 16'b0001000000100001;
  // upstream/rtl/mapper_detect:135
  assign n1827 = n1818[14:0]; // extract
  // upstream/rtl/mapper_detect:135
  assign n1829 = {n1827, 1'b0};
  // upstream/rtl/mapper_detect:132
  assign n1830 = n1821 ? n1826 : n1829;
  // upstream/rtl/mapper_detect:431
  assign n1831 = n1621 ? n1727 : n1830;
  // upstream/rtl/mapper_detect:437
  assign n1832 = romad[12:0]; // extract
  // upstream/rtl/mapper_detect:437
  assign n1834 = n1832 == 13'b0000000000000;
  // upstream/rtl/mapper_detect:438
  assign n1835 = romad[20:13]; // extract
  // upstream/rtl/mapper_detect:438
  assign n1837 = n1835 == 8'b00000000;
  // upstream/rtl/mapper_detect:437
  assign n1838 = n1839 ? romdt : n1616;
  // upstream/rtl/mapper_detect:437
  assign n1839 = n1837 & n1834;
  // upstream/rtl/mapper_detect:442
  assign n1840 = romad[20:13]; // extract
  // upstream/rtl/mapper_detect:442
  assign n1842 = n1840 == 8'b00000000;
  // upstream/rtl/mapper_detect:442
  assign n1843 = romad[12:0]; // extract
  // upstream/rtl/mapper_detect:442
  assign n1845 = n1843 == 13'b0000000000001;
  // upstream/rtl/mapper_detect:442
  assign n1846 = n1845 & n1842;
  // upstream/rtl/mapper_detect:442
  assign n1847 = n1846 ? romdt : n1618;
  // upstream/rtl/mapper_detect:447
  assign n1848 = romad[20:13]; // extract
  // upstream/rtl/mapper_detect:447
  assign n1850 = n1848 + 8'b00000001;
  // upstream/rtl/mapper_detect:447
  assign n1851 = $unsigned(n1850) > $unsigned(rom_size_pages);
  // upstream/rtl/mapper_detect:448
  assign n1852 = romad[20:13]; // extract
  // upstream/rtl/mapper_detect:448
  assign n1854 = n1852 + 8'b00000001;
  // upstream/rtl/mapper_detect:447
  assign n1855 = n1851 ? n1854 : n1604;
  // upstream/rtl/mapper_detect:457
  assign n1857 = $unsigned(romad) < $unsigned(25'b0000000001000000000000000);
  // upstream/rtl/mapper_detect:461
  assign n1859 = romdt == 8'b00110010;
  // upstream/rtl/mapper_detect:461
  assign n1861 = n1859 ? 2'b01 : n1608;
  // upstream/rtl/mapper_detect:459
  assign n1863 = zem_scan_state == 2'b00;
  // upstream/rtl/mapper_detect:464
  assign n1865 = zem_scan_state == 2'b01;
  // upstream/rtl/mapper_detect:471
  assign n1867 = romdt == 8'b00000000;
  // upstream/rtl/mapper_detect:472
  assign n1869 = zem_scan_lo == 8'b00000010;
  // upstream/rtl/mapper_detect:473
  assign n1871 = zem_scan_lo == 8'b00000011;
  // upstream/rtl/mapper_detect:472
  assign n1872 = n1869 | n1871;
  // upstream/rtl/mapper_detect:474
  assign n1874 = zem_scan_lo == 8'b00000100;
  // upstream/rtl/mapper_detect:473
  assign n1875 = n1872 | n1874;
  // upstream/rtl/mapper_detect:471
  assign n1876 = n1875 & n1867;
  // upstream/rtl/mapper_detect:475
  assign n1877 = {25'b0, zem_count_0002};  // uext
  // upstream/rtl/mapper_detect:475
  assign n1879 = $signed(n1877) < $signed(32'b00000000000000000000000001111111);
  // upstream/rtl/mapper_detect:476
  assign n1880 = {25'b0, zem_count_0002};  // uext
  // upstream/rtl/mapper_detect:476
  assign n1882 = n1880 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:476
  assign n1883 = n1882[6:0];  // trunc
  // upstream/rtl/mapper_detect:471
  assign n1884 = n1899 ? n1883 : n1612;
  // upstream/rtl/mapper_detect:479
  assign n1886 = romdt == 8'b11111111;
  // upstream/rtl/mapper_detect:479
  assign n1888 = zem_scan_lo == 8'b11111111;
  // upstream/rtl/mapper_detect:479
  assign n1889 = n1888 & n1886;
  // upstream/rtl/mapper_detect:480
  assign n1890 = {25'b0, zem_count_ffff};  // uext
  // upstream/rtl/mapper_detect:480
  assign n1892 = $signed(n1890) < $signed(32'b00000000000000000000000001111111);
  // upstream/rtl/mapper_detect:481
  assign n1893 = {25'b0, zem_count_ffff};  // uext
  // upstream/rtl/mapper_detect:481
  assign n1895 = n1893 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:481
  assign n1896 = n1895[6:0];  // trunc
  // upstream/rtl/mapper_detect:479
  assign n1897 = n1898 ? n1896 : n1614;
  // upstream/rtl/mapper_detect:479
  assign n1898 = n1892 & n1889;
  // upstream/rtl/mapper_detect:471
  assign n1899 = n1879 & n1876;
  // upstream/rtl/mapper_detect:471
  assign n1900 = n1876 ? n1614 : n1897;
  // upstream/rtl/mapper_detect:486
  assign n1902 = romdt == 8'b00110010;
  // upstream/rtl/mapper_detect:486
  assign n1905 = n1902 ? 2'b01 : 2'b00;
  // upstream/rtl/mapper_detect:468
  assign n1907 = zem_scan_state == 2'b10;
  // upstream/rtl/mapper_detect:458
  assign n1908 = {n1907, n1865, n1863};
  // upstream/rtl/mapper_detect:458
  always @*
    case (n1908)
      3'b100: n1911 = n1905;
      3'b010: n1911 = 2'b10;
      3'b001: n1911 = n1861;
      default: n1911 = 2'b00;
    endcase
  // upstream/rtl/mapper_detect:458
  always @*
    case (n1908)
      3'b100: n1912 = n1610;
      3'b010: n1912 = romdt;
      3'b001: n1912 = n1610;
      default: n1912 = n1610;
    endcase
  // upstream/rtl/mapper_detect:458
  always @*
    case (n1908)
      3'b100: n1913 = n1884;
      3'b010: n1913 = n1612;
      3'b001: n1913 = n1612;
      default: n1913 = n1612;
    endcase
  // upstream/rtl/mapper_detect:458
  always @*
    case (n1908)
      3'b100: n1914 = n1900;
      3'b010: n1914 = n1614;
      3'b001: n1914 = n1614;
      default: n1914 = n1614;
    endcase
  // upstream/rtl/mapper_detect:495
  assign n1916 = romad == 25'b0000000000111111111111111;
  // upstream/rtl/mapper_detect:496
  assign n1917 = {25'b0, zem_count_0002};  // uext
  // upstream/rtl/mapper_detect:496
  assign n1918 = {25'b0, zem_count_ffff};  // uext
  // upstream/rtl/mapper_detect:496
  assign n1920 = n1918 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:496
  assign n1921 = $signed(n1917) > $signed(n1920);
  // upstream/rtl/mapper_detect:457
  assign n1923 = n1925 ? 1'b1 : n1606;
  // upstream/rtl/mapper_detect:495
  assign n1924 = n1921 & n1916;
  // upstream/rtl/mapper_detect:457
  assign n1925 = n1924 & n1857;
  // upstream/rtl/mapper_detect:457
  assign n1926 = n1857 ? n1911 : n1608;
  // upstream/rtl/mapper_detect:457
  assign n1927 = n1857 ? n1912 : n1610;
  // upstream/rtl/mapper_detect:457
  assign n1928 = n1857 ? n1913 : n1612;
  // upstream/rtl/mapper_detect:457
  assign n1929 = n1857 ? n1914 : n1614;
  // upstream/rtl/mapper_detect:503
  assign n1931 = romad == 25'b0000000000000000000000000;
  // upstream/rtl/mapper_detect:504
  assign n1933 = {24'b000000000000000000000000, romdt};
  // upstream/rtl/mapper_detect:504
  assign n1935 = 32'b11111111111111111111111111111111 ^ n1933;
  // upstream/rtl/mapper_detect:506
  assign n1937 = {24'b000000000000000000000000, romdt};
  // upstream/rtl/mapper_detect:506
  assign n1938 = rom_crc32 ^ n1937;
  // upstream/rtl/mapper_detect:503
  assign n1939 = n1931 ? n1935 : n1938;
  // upstream/rtl/mapper_detect:509
  assign n1940 = n1939[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1941 = n1939[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1943 = {1'b0, n1941};
  // upstream/rtl/mapper_detect:510
  assign n1945 = n1943 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1946 = n1939[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1948 = {1'b0, n1946};
  // upstream/rtl/mapper_detect:509
  assign n1949 = n1940 ? n1945 : n1948;
  // upstream/rtl/mapper_detect:509
  assign n1950 = n1949[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1951 = n1949[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1953 = {1'b0, n1951};
  // upstream/rtl/mapper_detect:510
  assign n1955 = n1953 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1956 = n1949[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1958 = {1'b0, n1956};
  // upstream/rtl/mapper_detect:509
  assign n1959 = n1950 ? n1955 : n1958;
  // upstream/rtl/mapper_detect:509
  assign n1960 = n1959[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1961 = n1959[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1963 = {1'b0, n1961};
  // upstream/rtl/mapper_detect:510
  assign n1965 = n1963 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1966 = n1959[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1968 = {1'b0, n1966};
  // upstream/rtl/mapper_detect:509
  assign n1969 = n1960 ? n1965 : n1968;
  // upstream/rtl/mapper_detect:509
  assign n1970 = n1969[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1971 = n1969[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1973 = {1'b0, n1971};
  // upstream/rtl/mapper_detect:510
  assign n1975 = n1973 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1976 = n1969[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1978 = {1'b0, n1976};
  // upstream/rtl/mapper_detect:509
  assign n1979 = n1970 ? n1975 : n1978;
  // upstream/rtl/mapper_detect:509
  assign n1980 = n1979[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1981 = n1979[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1983 = {1'b0, n1981};
  // upstream/rtl/mapper_detect:510
  assign n1985 = n1983 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1986 = n1979[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1988 = {1'b0, n1986};
  // upstream/rtl/mapper_detect:509
  assign n1989 = n1980 ? n1985 : n1988;
  // upstream/rtl/mapper_detect:509
  assign n1990 = n1989[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1991 = n1989[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n1993 = {1'b0, n1991};
  // upstream/rtl/mapper_detect:510
  assign n1995 = n1993 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n1996 = n1989[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n1998 = {1'b0, n1996};
  // upstream/rtl/mapper_detect:509
  assign n1999 = n1990 ? n1995 : n1998;
  // upstream/rtl/mapper_detect:509
  assign n2000 = n1999[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n2001 = n1999[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n2003 = {1'b0, n2001};
  // upstream/rtl/mapper_detect:510
  assign n2005 = n2003 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n2006 = n1999[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n2008 = {1'b0, n2006};
  // upstream/rtl/mapper_detect:509
  assign n2009 = n2000 ? n2005 : n2008;
  // upstream/rtl/mapper_detect:509
  assign n2010 = n2009[0]; // extract
  // upstream/rtl/mapper_detect:510
  assign n2011 = n2009[31:1]; // extract
  // upstream/rtl/mapper_detect:510
  assign n2013 = {1'b0, n2011};
  // upstream/rtl/mapper_detect:510
  assign n2015 = n2013 ^ 32'b11101101101110001000001100100000;
  // upstream/rtl/mapper_detect:512
  assign n2016 = n2009[31:1]; // extract
  // upstream/rtl/mapper_detect:512
  assign n2018 = {1'b0, n2016};
  // upstream/rtl/mapper_detect:509
  assign n2019 = n2010 ? n2015 : n2018;
  // upstream/rtl/mapper_detect:529
  assign n2049 = romad == 25'b0000000000000000000000000;
  // upstream/rtl/mapper_detect:537
  assign n2051 = $unsigned(romad) < $unsigned(25'b0000000001000000000000000);
  // upstream/rtl/mapper_detect:542
  assign n2052 = {30'b0, dahjee_skip};  // uext
  // upstream/rtl/mapper_detect:542
  assign n2054 = n2052 != 32'b00000000000000000000000000000000;
  // upstream/rtl/mapper_detect:543
  assign n2055 = {30'b0, dahjee_skip};  // uext
  // upstream/rtl/mapper_detect:543
  assign n2057 = n2055 - 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:543
  assign n2058 = n2057[1:0];  // trunc
  // upstream/rtl/mapper_detect:544
  assign n2060 = $unsigned(romad) >= $unsigned(25'b0000000000000000000000010);
  // upstream/rtl/mapper_detect:544
  assign n2062 = dahjee_prev2 == 8'b00110010;
  // upstream/rtl/mapper_detect:544
  assign n2063 = n2062 & n2060;
  // upstream/rtl/mapper_detect:545
  assign n2064 = romdt[7:5]; // extract
  // upstream/rtl/mapper_detect:545
  assign n2066 = n2064 == 3'b001;
  // upstream/rtl/mapper_detect:546
  assign n2067 = {18'b0, dahjee_count_23};  // uext
  // upstream/rtl/mapper_detect:546
  assign n2069 = n2067 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:546
  assign n2070 = n2069[13:0];  // trunc
  // upstream/rtl/mapper_detect:548
  assign n2072 = $unsigned(romdt) >= $unsigned(8'b11010000);
  // upstream/rtl/mapper_detect:549
  assign n2073 = {18'b0, dahjee_count_def};  // uext
  // upstream/rtl/mapper_detect:549
  assign n2075 = n2073 + 32'b00000000000000000000000000000001;
  // upstream/rtl/mapper_detect:549
  assign n2076 = n2075[13:0];  // trunc
  // upstream/rtl/mapper_detect:548
  assign n2078 = n2072 ? 2'b10 : dahjee_skip;
  // upstream/rtl/mapper_detect:548
  assign n2079 = n2072 ? n2076 : dahjee_count_def;
  // upstream/rtl/mapper_detect:545
  assign n2081 = n2066 ? 2'b10 : n2078;
  // upstream/rtl/mapper_detect:544
  assign n2082 = n2085 ? n2070 : dahjee_count_23;
  // upstream/rtl/mapper_detect:545
  assign n2083 = n2066 ? dahjee_count_def : n2079;
  // upstream/rtl/mapper_detect:544
  assign n2084 = n2063 ? n2081 : dahjee_skip;
  // upstream/rtl/mapper_detect:544
  assign n2085 = n2066 & n2063;
  // upstream/rtl/mapper_detect:544
  assign n2086 = n2063 ? n2083 : dahjee_count_def;
  // upstream/rtl/mapper_detect:542
  assign n2087 = n2054 ? n2058 : n2084;
  // upstream/rtl/mapper_detect:542
  assign n2088 = n2054 ? dahjee_count_23 : n2082;
  // upstream/rtl/mapper_detect:542
  assign n2089 = n2054 ? dahjee_count_def : n2086;
  // upstream/rtl/mapper_detect:557
  assign n2091 = $unsigned(romad) >= $unsigned(25'b0000000000010000000000000);
  // upstream/rtl/mapper_detect:557
  assign n2093 = $unsigned(romad) < $unsigned(25'b0000000000100000000000000);
  // upstream/rtl/mapper_detect:557
  assign n2094 = n2093 & n2091;
  // upstream/rtl/mapper_detect:557
  assign n2096 = romdt != 8'b11111111;
  // upstream/rtl/mapper_detect:557
  assign n2097 = n2096 & n2094;
  // upstream/rtl/mapper_detect:537
  assign n2099 = n2123 ? 1'b0 : dahjee_region_ff;
  // upstream/rtl/mapper_detect:561
  assign n2101 = romad == 25'b0000000000111111111111111;
  // upstream/rtl/mapper_detect:562
  assign n2102 = {18'b0, n2088};  // uext
  // upstream/rtl/mapper_detect:562
  assign n2104 = $signed(n2102) > $signed(32'b00000000000000000000000000001010);
  // upstream/rtl/mapper_detect:562
  assign n2105 = {18'b0, n2089};  // uext
  // upstream/rtl/mapper_detect:562
  assign n2107 = $signed(n2105) > $signed(32'b00000000000000000000000000001010);
  // upstream/rtl/mapper_detect:562
  assign n2108 = n2104 | n2107;
  // upstream/rtl/mapper_detect:562
  assign n2109 = n2108 & dahjee_region_ff;
  // upstream/rtl/mapper_detect:562
  assign n2110 = {18'b0, n2088};  // uext
  // upstream/rtl/mapper_detect:562
  assign n2111 = {18'b0, n2089};  // uext
  // upstream/rtl/mapper_detect:562
  assign n2112 = $signed(n2110) >= $signed(n2111);
  // upstream/rtl/mapper_detect:562
  assign n2113 = n2112 & n2109;
  // upstream/rtl/mapper_detect:537
  assign n2115 = n2117 ? 1'b1 : detect_dahjee_static;
  // upstream/rtl/mapper_detect:561
  assign n2116 = n2113 & n2101;
  // upstream/rtl/mapper_detect:537
  assign n2117 = n2116 & n2051;
  // upstream/rtl/mapper_detect:537
  assign n2118 = n2051 ? dahjee_prev1 : dahjee_prev2;
  // upstream/rtl/mapper_detect:537
  assign n2119 = n2051 ? romdt : dahjee_prev1;
  // upstream/rtl/mapper_detect:537
  assign n2120 = n2051 ? n2087 : dahjee_skip;
  // upstream/rtl/mapper_detect:537
  assign n2121 = n2051 ? n2088 : dahjee_count_23;
  // upstream/rtl/mapper_detect:537
  assign n2122 = n2051 ? n2089 : dahjee_count_def;
  // upstream/rtl/mapper_detect:537
  assign n2123 = n2097 & n2051;
  // upstream/rtl/mapper_detect:529
  assign n2127 = n2049 ? 1'b0 : n2115;
  // upstream/rtl/mapper_detect:529
  assign n2129 = n2049 ? 8'b00000000 : n2118;
  // upstream/rtl/mapper_detect:529
  assign n2130 = n2049 ? romdt : n2119;
  // upstream/rtl/mapper_detect:529
  assign n2132 = n2049 ? 2'b00 : n2120;
  // upstream/rtl/mapper_detect:529
  assign n2134 = n2049 ? 14'b00000000000000 : n2121;
  // upstream/rtl/mapper_detect:529
  assign n2136 = n2049 ? 14'b00000000000000 : n2122;
  // upstream/rtl/mapper_detect:529
  assign n2138 = n2049 ? 1'b1 : n2099;
  // upstream/rtl/mapper_detect:576
  assign n2164 = romad == 25'b0000000000000000000000000;
  // upstream/rtl/mapper_detect:576
  assign n2166 = n2164 ? 8'b11111111 : codies_byte_fe0;
  // upstream/rtl/mapper_detect:576
  assign n2168 = n2164 ? 8'b11111111 : codies_byte_fe3;
  // upstream/rtl/mapper_detect:576
  assign n2170 = n2164 ? 1'b0 : detect_codies_static;
  // upstream/rtl/mapper_detect:581
  assign n2172 = romad == 25'b0000000000111111111100000;
  // upstream/rtl/mapper_detect:581
  assign n2173 = n2172 ? romdt : n2166;
  // upstream/rtl/mapper_detect:584
  assign n2175 = romad == 25'b0000000000111111111100011;
  // upstream/rtl/mapper_detect:584
  assign n2176 = n2175 ? romdt : n2168;
  // upstream/rtl/mapper_detect:587
  assign n2178 = romad == 25'b0000000000111111111101111;
  // upstream/rtl/mapper_detect:588
  assign n2179 = codies_byte_fe0[3:0]; // extract
  // upstream/rtl/mapper_detect:588
  assign n2181 = $unsigned(n2179) <= $unsigned(4'b1001);
  // upstream/rtl/mapper_detect:589
  assign n2183 = codies_byte_fe3 == 8'b10010011;
  // upstream/rtl/mapper_detect:589
  assign n2185 = codies_byte_fe3 == 8'b10010100;
  // upstream/rtl/mapper_detect:589
  assign n2186 = n2183 | n2185;
  // upstream/rtl/mapper_detect:589
  assign n2188 = codies_byte_fe3 == 8'b10010101;
  // upstream/rtl/mapper_detect:589
  assign n2189 = n2186 | n2188;
  // upstream/rtl/mapper_detect:588
  assign n2190 = n2189 & n2181;
  // upstream/rtl/mapper_detect:590
  assign n2192 = romdt == 8'b00000000;
  // upstream/rtl/mapper_detect:589
  assign n2193 = n2192 & n2190;
  // upstream/rtl/mapper_detect:590
  assign n2194 = ~mapper_eeprom;
  // upstream/rtl/mapper_detect:590
  assign n2195 = n2194 & n2193;
  // upstream/rtl/mapper_detect:587
  assign n2197 = n2198 ? 1'b1 : n2170;
  // upstream/rtl/mapper_detect:587
  assign n2198 = n2195 & n2178;
  // upstream/rtl/mapper_detect:594
  assign n2200 = mapper_eeprom ? 1'b0 : n2197;
  // upstream/rtl/mapper_detect:414
  assign n2208 = romen ? n1855 : rom_size_pages;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2209 <= n2208;
  initial
    n2209 = 8'b00000000;
  // upstream/rtl/mapper_detect:414
  assign n2210 = romen ? n1831 : rom_crc16_run;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2211 <= n2210;
  initial
    n2211 = 16'b1111111111111111;
  // upstream/rtl/mapper_detect:414
  assign n2212 = romen ? n1923 : detect_zemina_static;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2213 <= n2212;
  initial
    n2213 = 1'b0;
  // upstream/rtl/mapper_detect:414
  assign n2214 = romen ? n1926 : zem_scan_state;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2215 <= n2214;
  initial
    n2215 = 2'b00;
  // upstream/rtl/mapper_detect:414
  assign n2216 = romen ? n1927 : zem_scan_lo;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2217 <= n2216;
  initial
    n2217 = 8'b00000000;
  // upstream/rtl/mapper_detect:414
  assign n2218 = romen ? n1928 : zem_count_0002;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2219 <= n2218;
  initial
    n2219 = 7'b0000000;
  // upstream/rtl/mapper_detect:414
  assign n2220 = romen ? n1929 : zem_count_ffff;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2221 <= n2220;
  initial
    n2221 = 7'b0000000;
  // upstream/rtl/mapper_detect:527
  assign n2222 = romen ? n2127 : detect_dahjee_static;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2223 <= n2222;
  initial
    n2223 = 1'b0;
  // upstream/rtl/mapper_detect:527
  assign n2224 = romen ? n2129 : dahjee_prev2;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2225 <= n2224;
  initial
    n2225 = 8'b00000000;
  // upstream/rtl/mapper_detect:527
  assign n2226 = romen ? n2130 : dahjee_prev1;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2227 <= n2226;
  initial
    n2227 = 8'b00000000;
  // upstream/rtl/mapper_detect:527
  assign n2228 = romen ? n2132 : dahjee_skip;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2229 <= n2228;
  initial
    n2229 = 2'b00;
  // upstream/rtl/mapper_detect:527
  assign n2230 = romen ? n2134 : dahjee_count_23;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2231 <= n2230;
  initial
    n2231 = 14'b00000000000000;
  // upstream/rtl/mapper_detect:527
  assign n2232 = romen ? n2136 : dahjee_count_def;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2233 <= n2232;
  initial
    n2233 = 14'b00000000000000;
  // upstream/rtl/mapper_detect:527
  assign n2234 = romen ? n2138 : dahjee_region_ff;
  // upstream/rtl/mapper_detect:527
  always @(posedge romcl)
    n2235 <= n2234;
  initial
    n2235 = 1'b0;
  // upstream/rtl/mapper_detect:574
  assign n2236 = romen ? n2173 : codies_byte_fe0;
  // upstream/rtl/mapper_detect:574
  always @(posedge clk_sys)
    n2237 <= n2236;
  initial
    n2237 = 8'b11111111;
  // upstream/rtl/mapper_detect:574
  assign n2238 = romen ? n2176 : codies_byte_fe3;
  // upstream/rtl/mapper_detect:574
  always @(posedge clk_sys)
    n2239 <= n2238;
  initial
    n2239 = 8'b11111111;
  // upstream/rtl/mapper_detect:574
  assign n2240 = romen ? n2200 : detect_codies_static;
  // upstream/rtl/mapper_detect:574
  always @(posedge clk_sys)
    n2241 <= n2240;
  initial
    n2241 = 1'b0;
  // upstream/rtl/mapper_detect:385
  assign n2242 = romen ? n1583 : castle_signature_match;
  // upstream/rtl/mapper_detect:385
  always @(posedge romcl)
    n2243 <= n2242;
  initial
    n2243 = 10'b0000000000;
  // upstream/rtl/mapper_detect:385
  assign n2244 = romen ? n1585 : detect_castle_static;
  // upstream/rtl/mapper_detect:385
  always @(posedge romcl)
    n2245 <= n2244;
  initial
    n2245 = 1'b0;
  // upstream/rtl/mapper_detect:414
  assign n2246 = romen ? n2019 : rom_crc32;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2247 <= n2246;
  initial
    n2247 = 32'b11111111111111111111111111111111;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2248 <= n1515;
  initial
    n2248 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2249 <= n1517;
  initial
    n2249 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2250 <= n1519;
  initial
    n2250 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2251 <= n1521;
  initial
    n2251 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2252 <= n1523;
  initial
    n2252 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2253 <= n1525;
  initial
    n2253 = 2'b00;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2254 <= n1527;
  initial
    n2254 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2255 <= n1529;
  initial
    n2255 = 1'b0;
  // upstream/rtl/mapper_detect:274
  always @(posedge clk_sys)
    n2256 <= n1531;
  initial
    n2256 = 16'b0000000000000000;
  // upstream/rtl/mapper_detect:414
  assign n2257 = romen ? n1838 : rom_page0_byte0;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2258 <= n2257;
  initial
    n2258 = 8'b11111111;
  // upstream/rtl/mapper_detect:414
  assign n2259 = romen ? n1847 : rom_page0_byte1;
  // upstream/rtl/mapper_detect:414
  always @(posedge romcl)
    n2260 <= n2259;
  initial
    n2260 = 8'b11111111;
  // upstream/rtl/mapper_detect:394
  reg [7:0] n2261[9:0] ; // memory
  initial begin
    n2261[9] = 8'b00110110;
    n2261[8] = 8'b00111000;
    n2261[7] = 8'b00111001;
    n2261[6] = 8'b00110001;
    n2261[5] = 8'b00100000;
    n2261[4] = 8'b01001001;
    n2261[3] = 8'b01001001;
    n2261[2] = 8'b01000011;
    n2261[1] = 8'b01010011;
    n2261[0] = 8'b01000001;
    end
  assign n2263 = n2261[n1558];
  // upstream/rtl/mapper_detect:394
  // upstream/rtl/mapper_detect:393
  assign n2264 = n1558[3]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2265 = ~n2264;
  // upstream/rtl/mapper_detect:393
  assign n2266 = n1558[2]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2267 = ~n2266;
  // upstream/rtl/mapper_detect:393
  assign n2268 = n2265 & n2267;
  // upstream/rtl/mapper_detect:393
  assign n2269 = n2265 & n2266;
  // upstream/rtl/mapper_detect:393
  assign n2270 = n2264 & n2267;
  // upstream/rtl/mapper_detect:393
  assign n2271 = n1558[1]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2272 = ~n2271;
  // upstream/rtl/mapper_detect:393
  assign n2273 = n2268 & n2272;
  // upstream/rtl/mapper_detect:393
  assign n2274 = n2268 & n2271;
  // upstream/rtl/mapper_detect:393
  assign n2275 = n2269 & n2272;
  // upstream/rtl/mapper_detect:393
  assign n2276 = n2269 & n2271;
  // upstream/rtl/mapper_detect:393
  assign n2277 = n2270 & n2272;
  // upstream/rtl/mapper_detect:393
  assign n2278 = n1558[0]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2279 = ~n2278;
  // upstream/rtl/mapper_detect:393
  assign n2280 = n2273 & n2279;
  // upstream/rtl/mapper_detect:393
  assign n2281 = n2273 & n2278;
  // upstream/rtl/mapper_detect:393
  assign n2282 = n2274 & n2279;
  // upstream/rtl/mapper_detect:393
  assign n2283 = n2274 & n2278;
  // upstream/rtl/mapper_detect:393
  assign n2284 = n2275 & n2279;
  // upstream/rtl/mapper_detect:393
  assign n2285 = n2275 & n2278;
  // upstream/rtl/mapper_detect:393
  assign n2286 = n2276 & n2279;
  // upstream/rtl/mapper_detect:393
  assign n2287 = n2276 & n2278;
  // upstream/rtl/mapper_detect:393
  assign n2288 = n2277 & n2279;
  // upstream/rtl/mapper_detect:393
  assign n2289 = n2277 & n2278;
  // upstream/rtl/mapper_detect:393
  assign n2290 = castle_signature_match[0]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2291 = n2280 ? 1'b0 : n2290;
  // upstream/rtl/mapper_detect:393
  assign n2292 = castle_signature_match[1]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2293 = n2281 ? 1'b0 : n2292;
  // upstream/rtl/mapper_detect:393
  assign n2294 = castle_signature_match[2]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2295 = n2282 ? 1'b0 : n2294;
  // upstream/rtl/mapper_detect:393
  assign n2296 = castle_signature_match[3]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2297 = n2283 ? 1'b0 : n2296;
  // upstream/rtl/mapper_detect:393
  assign n2298 = castle_signature_match[4]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2299 = n2284 ? 1'b0 : n2298;
  // upstream/rtl/mapper_detect:393
  assign n2300 = castle_signature_match[5]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2301 = n2285 ? 1'b0 : n2300;
  // upstream/rtl/mapper_detect:393
  assign n2302 = castle_signature_match[6]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2303 = n2286 ? 1'b0 : n2302;
  // upstream/rtl/mapper_detect:393
  assign n2304 = castle_signature_match[7]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2305 = n2287 ? 1'b0 : n2304;
  // upstream/rtl/mapper_detect:393
  assign n2306 = castle_signature_match[8]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2307 = n2288 ? 1'b0 : n2306;
  // upstream/rtl/mapper_detect:393
  assign n2308 = castle_signature_match[9]; // extract
  // upstream/rtl/mapper_detect:393
  assign n2309 = n2289 ? 1'b0 : n2308;
  // upstream/rtl/mapper_detect:393
  assign n2310 = {n2309, n2307, n2305, n2303, n2301, n2299, n2297, n2295, n2293, n2291};
  // upstream/rtl/mapper_detect:395
  assign n2311 = n1558[3]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2312 = ~n2311;
  // upstream/rtl/mapper_detect:395
  assign n2313 = n1558[2]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2314 = ~n2313;
  // upstream/rtl/mapper_detect:395
  assign n2315 = n2312 & n2314;
  // upstream/rtl/mapper_detect:395
  assign n2316 = n2312 & n2313;
  // upstream/rtl/mapper_detect:395
  assign n2317 = n2311 & n2314;
  // upstream/rtl/mapper_detect:395
  assign n2318 = n1558[1]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2319 = ~n2318;
  // upstream/rtl/mapper_detect:395
  assign n2320 = n2315 & n2319;
  // upstream/rtl/mapper_detect:395
  assign n2321 = n2315 & n2318;
  // upstream/rtl/mapper_detect:395
  assign n2322 = n2316 & n2319;
  // upstream/rtl/mapper_detect:395
  assign n2323 = n2316 & n2318;
  // upstream/rtl/mapper_detect:395
  assign n2324 = n2317 & n2319;
  // upstream/rtl/mapper_detect:395
  assign n2325 = n1558[0]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2326 = ~n2325;
  // upstream/rtl/mapper_detect:395
  assign n2327 = n2320 & n2326;
  // upstream/rtl/mapper_detect:395
  assign n2328 = n2320 & n2325;
  // upstream/rtl/mapper_detect:395
  assign n2329 = n2321 & n2326;
  // upstream/rtl/mapper_detect:395
  assign n2330 = n2321 & n2325;
  // upstream/rtl/mapper_detect:395
  assign n2331 = n2322 & n2326;
  // upstream/rtl/mapper_detect:395
  assign n2332 = n2322 & n2325;
  // upstream/rtl/mapper_detect:395
  assign n2333 = n2323 & n2326;
  // upstream/rtl/mapper_detect:395
  assign n2334 = n2323 & n2325;
  // upstream/rtl/mapper_detect:395
  assign n2335 = n2324 & n2326;
  // upstream/rtl/mapper_detect:395
  assign n2336 = n2324 & n2325;
  // upstream/rtl/mapper_detect:395
  assign n2337 = n2310[0]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2338 = n2327 ? 1'b1 : n2337;
  // upstream/rtl/mapper_detect:395
  assign n2339 = n2310[1]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2340 = n2328 ? 1'b1 : n2339;
  // upstream/rtl/mapper_detect:395
  assign n2341 = n2310[2]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2342 = n2329 ? 1'b1 : n2341;
  // upstream/rtl/mapper_detect:395
  assign n2343 = n2310[3]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2344 = n2330 ? 1'b1 : n2343;
  // upstream/rtl/mapper_detect:395
  assign n2345 = n2310[4]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2346 = n2331 ? 1'b1 : n2345;
  // upstream/rtl/mapper_detect:395
  assign n2347 = n2310[5]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2348 = n2332 ? 1'b1 : n2347;
  // upstream/rtl/mapper_detect:395
  assign n2349 = n2310[6]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2350 = n2333 ? 1'b1 : n2349;
  // upstream/rtl/mapper_detect:395
  assign n2351 = n2310[7]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2352 = n2334 ? 1'b1 : n2351;
  // upstream/rtl/mapper_detect:395
  assign n2353 = n2310[8]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2354 = n2335 ? 1'b1 : n2353;
  // upstream/rtl/mapper_detect:395
  assign n2355 = n2310[9]; // extract
  // upstream/rtl/mapper_detect:395
  assign n2356 = n2336 ? 1'b1 : n2355;
  // upstream/rtl/mapper_detect:395
  assign n2357 = {n2356, n2354, n2352, n2350, n2348, n2346, n2344, n2342, n2340, n2338};
endmodule
