// RUN: %lacsap %s && ./%{s:stem}  < ./%{s:stem}.in| FileCheck %s
program sgn;

uses math;

var
   i : integer;
   a : integer;
   b : real;

begin
   writeln('sign(1)        =', sign(1));
   writeln('sign(0)        =', sign(0));
   writeln('sign(3)        =', sign(3));
   writeln('sign(380000000)=', sign(380000000));
   writeln('sign(-2)       =', sign(-2));
   writeln('sign(-2.0)     =', sign(-2.0));
   writeln('sign(0.0)     =', sign(0.0));
   writeln('sign(20.00)    =', sign(20.0));
   writeln('sign(2000.0)   =', sign(2000.0));
   writeln('sign(-2E-19)   =', sign(-2E-19));
   writeln('sign(2E18)     =', sign(2E18));

   for i := 1 to 3 do
   begin
      readln(a);
      writeln('sign(a)=', sign(a));
      readln(b);
      writeln('sign(b)=', sign(b));
   end;
end.
// CHECK: sign(1)        =1
// CHECK: sign(0)        =0
// CHECK: sign(3)        =1
// CHECK: sign(380000000)=1
// CHECK: sign(-2)       =-1
// CHECK: sign(-2.0)     =-1
// CHECK: sign(0.0)      =0
// CHECK: sign(20.00)    =1
// CHECK: sign(2000.0)   =1
// CHECK: sign(-2E-19)   =-1
// CHECK: sign(2E18)     =1
// CHECK: sign(a)=1
// CHECK: sign(b)=-1
// CHECK: sign(a)=-1
// CHECK: sign(b)=1
// CHECK: sign(a)=1
// CHECK: sign(b)=0


