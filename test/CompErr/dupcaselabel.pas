// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

var
   x: integer;

begin
   case x of
// CHECK: [[@LINE-1]]:1: Error: Duplicate case label 8
     8, 8 : writeln("8");
     maxint : writeln("Maxint");
   end;
end.
