// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

type
   SchSet(m: integer; n: char) = set of m..n;
// CHECK: [[@LINE-1]]:43: Error: Expected same type for both high and low variable
// CHECK-NOT: Error:
begin
end.
