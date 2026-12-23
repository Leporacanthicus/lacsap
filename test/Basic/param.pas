// RUN: %lacsap %s && ./%{s:stem} 1 fun "quoted string" | FileCheck %s
program param;

var
   i   : integer;

begin
   for i := 0 to ParamCount do begin
      writeln('Param ', i:1, '="', paramstr(i), '"');
   end;
end.
// CHECK: Param 1="1"
// CHECK: Param 2="fun"
// CHECK: Param 3="quoted string"
