// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

var
   a : integer;
   b : integer;
   a : integer;
// CHECK: [[@LINE-1]]:16: Error: Name 'a' is already defined

begin
end.
