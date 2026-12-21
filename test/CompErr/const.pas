// RUN: not %lacsap %s 2>&1 | FileCheck %s
program k;

var
   a : integer;

const
   b = a * 7;
// CHECK: [[@LINE-1]]:8: Error: Invalid constant value
begin
   writeln(b);
end.
