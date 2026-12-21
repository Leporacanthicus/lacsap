// RUN: not %lacsap %s 2>&1 | FileCheck %s
program f;

var
   i : ^integer;

begin
   for i := 0 to 30 do
// CHECK: [[@LINE-1]]:10: Error: Loop iteration variable must be integral type
      writeln(i:5);
end.
