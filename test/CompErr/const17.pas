// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

type
   c = (red, green, blue);

const
   b = -blue;
// CHECK: [[@LINE-1]]:10: Error: Unary + or - not allowed for enum constants
// CHECK-NOT: Error:
begin
end.
