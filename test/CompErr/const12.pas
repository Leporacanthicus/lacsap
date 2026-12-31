// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = -'test';
// CHECK: [[@LINE-1]]:10: Error: Unary operation not allowed for string constants
// CHECK-NOT: Error:
begin
end.
