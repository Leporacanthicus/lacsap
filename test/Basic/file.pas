// RUN: %lacsap %s 2>&1 | FileCheck -allow-empty %s
program ff;

const
   a = 0;
   b = 255;

type
   r  = 1..200;
   f1 = file of 1..99;
   f2 = file of a..b;
   f3 =  file of r;
   
begin
end.
// CHECK-NOT: Error:
