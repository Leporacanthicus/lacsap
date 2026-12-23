// RUN: not %lacsap %s 2>&1 | FileCheck %s
program badread;

var
   v : integer;
begin
   readstr(v);
// CHECK: [[@LINE-1]]:14: Error: First argument to ReadStr should be a string
end.
