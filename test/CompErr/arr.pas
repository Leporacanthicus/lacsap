// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

var a: array [1..10] of integer;
begin
   writeln(a[1, 2]);
   // CHECK: [[@LINE-1]]:20: Error: Too many indices
end.
