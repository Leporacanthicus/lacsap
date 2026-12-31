// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c = not 42.0;
// CHECK: [[@LINE-1]]:13: Error: Unary 'not' is not allowed for real constants
// CHECK-NOT: Error:
begin
end.
