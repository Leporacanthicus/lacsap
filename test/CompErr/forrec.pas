// RUN: not %lacsap %s 2>&1 | FileCheck %s
program f;

var
   i : record
	  x :integer;
       end;

begin
   for i := 0 to 30 do
// CHECK: [[@LINE-1]]:10: Error: Loop iteration variable must be integral type
      writeln(i:5:2);
end.
