// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program cap;

var
   v : string(15);

begin
   v := "Pascal Code";
   writeln("len=", length(v), " cap=", v.capacity);
end.
// CHECK: len=11 cap=15
