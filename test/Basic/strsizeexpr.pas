// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program ss;

var
   s: string[12+13];

begin
   s := "Some text";
   writeln(s);
end.
// CHECK: Some text
