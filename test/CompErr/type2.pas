// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   t = 1..9;
   u = 1..10;
   99 = 1..11;
// CHECK: [[@LINE-1]]:5: Error: Unexpected token in type declaration
// CHECK-NOT: Error:
begin
end.
