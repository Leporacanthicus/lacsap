// RUN: not %lacsap %s 2>&1 | FileCheck %s
program h;

var
   j : integer;

begin
   nil;
// CHECK: [[@LINE-1]]:8: Error: Syntax error
   true;
   j;
end.

