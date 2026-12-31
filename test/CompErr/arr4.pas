// RUN: not %lacsap %s 2>&1 | FileCheck %s
program q;

var a: array [real] of integer;
// CHECK: [[@LINE-1]]:20: Error: Type used as index specification should be integral type
// CHECK-NOT: Error:
begin
end.
