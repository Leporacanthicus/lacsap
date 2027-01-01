// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   ptr =  ^rec;
// CHECK: [[@LINE-1]]:10: Error: Forward declared pointer type not declared: rec
// CHECK-NOT: Error:
begin
end.
