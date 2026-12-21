// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

procedure p;

begin
   goto 1;
//CHECK: [[@LINE-1]]:10: Error: Label not defined
end; { p }



begin
   1:
     p;
end.
