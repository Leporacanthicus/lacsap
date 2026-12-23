// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program forinset;

type
   smallRange = 1..20;	
   bigRange   = 1000..1500;

var
   c: char;
   b: integer;
   s1: set of char;
   s2: set of smallRange;
   s3: set of bigRange;

begin
   s1 := ['a', 'b', 'c', 'w', 'x', 'y', 'z'];
   for c in s1 do
      writeln(c);

   s2 := [1, 7, 14];
   for b in s2 do
      writeln(b);
   
   s3 := [1000..1005] + [1100..1102, 1299..1301, 1490..1500];
   for b in s3 do
      writeln(b);
end.
// CHECK: a
// CHECK: b
// CHECK: c
// CHECK: w
// CHECK: x
// CHECK: y
// CHECK: z
// CHECK: 1
// CHECK: 7
// CHECK: 14
// CHECK: 1000
// CHECK: 1001
// CHECK: 1002
// CHECK: 1003
// CHECK: 1004
// CHECK: 1005
// CHECK: 1100
// CHECK: 1101
// CHECK: 1102
// CHECK: 1299
// CHECK: 1300
// CHECK: 1301
// CHECK: 1490
// CHECK: 1491
// CHECK: 1492
// CHECK: 1493
// CHECK: 1494
// CHECK: 1495
// CHECK: 1496
// CHECK: 1497
// CHECK: 1498
// CHECK: 1499
// CHECK: 1500
