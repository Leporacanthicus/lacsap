// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program p;

var
   a :  integer;

begin
   a := 8;
   for a := 1 to 14 do begin
      write(a, ": ");
      case a of
	1..6: writeln("A bit too small");
	7..8: writeln("About right");
	9..12: writeln("A bit too large");
	otherwise writeln("Way off");
      end;
   end;
end.
// CHECK: 1: A bit too small
// CHECK: 2: A bit too small
// CHECK: 3: A bit too small
// CHECK: 4: A bit too small
// CHECK: 5: A bit too small
// CHECK: 6: A bit too small
// CHECK: 7: About right
// CHECK: 8: About right
// CHECK: 9: A bit too large
// CHECK: 10: A bit too large
// CHECK: 11: A bit too large
// CHECK: 12: A bit too large
// CHECK: 13: Way off
// CHECK: 14: Way off


