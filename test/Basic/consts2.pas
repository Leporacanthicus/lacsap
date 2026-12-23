// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program constants2;

begin
   writeln("maxint=", maxint);
   writeln("maxlongint=", maxlongint);
   writeln("maxreal=", maxreal);
   writeln("minreal=", minreal);
   writeln("maxchar=", maxchar);
   writeln("pi=", pi);
   writeln("epsreal=", epsreal);
end.
// CHECK: maxint=2147483647
// CHECK: maxlongint=9223372036854775807
// CHECK: maxreal= 1.797693E+308
// CHECK: minreal=-1.797693E+308
// CHECK: maxchar=255
// CHECK: pi= 3.141593E+00
// CHECK: epsreal= 2.220446E-16
