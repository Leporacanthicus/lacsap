// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program tu;

uses unit_file;

var
   v :  uutype;

begin
   v := 18;
   writeln(uui:5);
   uufoo(v);
   writeln(uui:5);
end.
// CHECK: 9
// CHECK: Hello from a unit
// CHECK: 25

