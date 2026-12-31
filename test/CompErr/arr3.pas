// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

var a: array [10..8] of integer;
// CHECK: [[@LINE-1]]:19: Error: Invalid range specification
// CHECK-NOT: Error:
begin
end.
