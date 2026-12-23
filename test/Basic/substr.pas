// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program ss;

var
   s : string;

begin
   s := 'abcdefghijklmnopqrstuvwxyz';
   writeln(substr(s, 14));
   writeln(substr(s, 14, 11));
   writeln(substr(s, 1, 13));
end.
// CHECK: nopqrstuvwxyz
// CHECK-NOT: nopqrstuvwxyz
// CHECK: nopqrstuvwx
// CHECK: abcdefghijklm
