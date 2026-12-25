// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;

type
   c =  char;

var
   a : integer;
   b : integer;
   c : integer;
// CHECK: [[@LINE-1]]:16: Error: Name 'c' is already defined

begin
end.
