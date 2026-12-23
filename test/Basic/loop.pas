// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program loop;

var
   a : array [char] of integer;
   i : char;

begin
   for i := chr(0) to chr(255) do
      a[i] := ord(i);
   for i := chr(0) to chr(255) do
      writeln(a[i]);
end.
// CHECK:   0
// CHECK-NEXT: 1
// CHECK-NEXT: 2
// CHECK-NEXT: 3
// CHECK-NEXT: 4
// CHECK-NEXT: 5
// CHECK-NEXT: 6
// ... ... ...
// CHECK: 127
// CHECK-NEXT: 128
// CHECK-NEXT: 129
// CHECK-NEXT: 130
// CHECK-NEXT: 131
// ... ... ...
// CHECK: 200
// CHECK-NEXT: 201
// CHECK-NEXT: 202
// CHECK-NEXT: 203
// CHECK-NEXT: 204
// CHECK-NEXT: 205
// ... ... ...
// CHECK: 250
// CHECK-NEXT: 251
// CHECK-NEXT: 252
// CHECK-NEXT: 253
// CHECK-NEXT: 254
// CHECK-NEXT: 255
