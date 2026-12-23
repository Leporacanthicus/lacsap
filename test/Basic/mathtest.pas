// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program math;

begin
   writeln('sin(0.5)=', sin(0.5):8:5);
   writeln('cos(0.5)=', cos(0.5):8:5);
   writeln('atan(0.5)=', arctan(0.5):8:5);
   writeln('exp(0.5)=', exp(0.5):8:5);
   writeln('ln(0.5)=', ln(0.5):8:5);
   writeln('sqr(0.5)=', sqr(0.5):8:5);
   writeln('sqrt(0.5)=', sqrt(0.5):8:5);
end.
// CHECK: sin(0.5)= 0.47943
// CHECK: cos(0.5)= 0.87758
// CHECK: atan(0.5)= 0.46365
// CHECK: exp(0.5)= 1.64872
// CHECK: ln(0.5)=-0.69315
// CHECK: sqr(0.5)= 0.25000
// CHECK: sqrt(0.5)= 0.70711
