// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

const
   a = 1;
   b = 'c';

type
   r =  a..b;
// CHECK: [[@LINE-1]]:11: Error: Expect same type on both sides

begin
end.
