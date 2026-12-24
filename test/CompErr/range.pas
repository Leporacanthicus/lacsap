// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

type
   r =  1..'c';
// CHECK: [[@LINE-1]]:12: Error: Expect same type on both sides

begin
end.
