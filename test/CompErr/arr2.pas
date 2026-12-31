// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

var a: array [1..'a'] of integer;
// CHECK: [[@LINE-1]]:18: Error: Expect same type on both sides
// CHECK-NOT: Error:
begin
end.
