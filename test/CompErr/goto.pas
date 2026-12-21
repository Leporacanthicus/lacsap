// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

label 1;

procedure p;

begin
   goto 1;
//CHECK: [[@LINE-1]]:10: Error: Label and GOTO need to be declared in the same scope
end; { p }

begin
   1:
     p;
end.
