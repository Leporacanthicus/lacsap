// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program double_begin;

var
   i :  integer;

begin
   for i := 1 to 4 do
   begin
   begin
      writeln('i=', i:2);
   end;
   end;
end.
// CHECK: 1
// CHECK: 2
// CHECK: 3
// CHECK: 4
