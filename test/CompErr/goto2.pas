// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

procedure p;

label 1;
   
begin
{   goto 1;}
end; { p }


begin
   1:
//CHECK: [[@LINE-1]]:5: Error: Can't use label in a  different scope than the declaration
     p;
end.
