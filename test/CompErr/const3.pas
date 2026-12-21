// RUN: not %lacsap %s 2>&1 | FileCheck %s
program j;

const
   c =  1928937892137891798371983798128217982173891;
// CHECK: [[@LINE-1]]:10: Error: Invalid constant value
begin
   writeln(c);
end.
