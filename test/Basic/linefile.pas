// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program testlinefile;

begin
   writeln(__FILE__, ':', __LINE__:1);
   writeln(__FILE__, ':', __LINE__:1);
end.
// CHECK: linefile.pas:5
// CHECK: linefile.pas:6
