// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

type
   SchSet(n: char) = set of 1..n;
// CHECK: [[@LINE-1]]:34: Error: Expected same type for schema range
// CHECK-NOT: Error:
begin
end.
