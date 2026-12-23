// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program caserange;

var
   i : integer;

begin
   for i := 1 to 15 do
      case i * 1001 of
	1000..1999: writeln("One thousand: ", i * 1001);
	2000..2999: writeln("Two thousand: ", i * 1001);
	3000..3999: writeln("Three thousand: ", i * 1001);
	4000..4999: writeln("Four thousand: ", i * 1001);
	5000..5999: writeln("Five thousand: ", i * 1001);
	6000..6999: writeln("Six thousand: ", i * 1001);
	7000..7999: writeln("Seven thousand: ", i * 1001);
	8000..8999: writeln("Eight thousand: ", i * 1001);
	9000..9999: writeln("Nine thousand: ", i * 1001);
	10000..10999: writeln("Ten thousand: ", i * 1001);
	11000..11999: writeln("Eleven thousand: ", i * 1001);
	12000..12999: writeln("Twelve thousand: ", i * 1001);
	13000..13999: writeln("Thirteen thousand: ", i * 1001);
	14000..14999: writeln("Fourteen thousand: ", i * 1001);
	15000..15999: writeln("Fifteen thousand: ", i * 1001);
	otherwise Writeln("Don't know");
      end;
end.
// CHECK: One thousand: 1001
// CHECK: Two thousand: 2002
// CHECK: Three thousand: 3003
// CHECK: Four thousand: 4004
// CHECK: Five thousand: 5005
// CHECK: Six thousand: 6006
// CHECK: Seven thousand: 7007
// CHECK: Eight thousand: 8008
// CHECK: Nine thousand: 9009
// CHECK: Ten thousand: 10010
// CHECK: Eleven thousand: 11011
// CHECK: Twelve thousand: 12012
// CHECK: Thirteen thousand: 13013
// CHECK: Fourteen thousand: 14014
// CHECK: Fifteen thousand: 15015
