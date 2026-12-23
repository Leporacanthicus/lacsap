// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program b;

var
   m : bindingtype;
   t : text;

begin
   m := binding(t);
   m.Name := "myfile.txt";
   Bind(t, m);
   if Binding(t).Bound then
      writeln("Success")
   else
      writeln("Failed");
end.
// CHECK: Failed
