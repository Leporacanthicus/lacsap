// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

var
   x : integer;

begin
   case x of
     1..v: ;
// CHECK: [[@LINE-1]]:10: Error: Case label with range is not valid constant
   else:
   end;
end.
