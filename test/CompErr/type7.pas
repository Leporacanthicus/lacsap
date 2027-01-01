// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   a =  array [] of integer;
// CHECK: [[@LINE-1]]:18: Error: Expected array size to be declared
// CHECK-NOT: Error:
begin
end.
