// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

var
   x : integer;

begin
   case x of
     1 v: ;
// CHECK: [[@LINE-1]]:7: Error: Malformed case-label
   else:
   end;
end.
