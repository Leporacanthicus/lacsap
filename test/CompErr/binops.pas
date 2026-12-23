// RUN: not %lacsap %s 2>&1 | FileCheck %s
program binops;

(* Test invalid binary operations *)

begin
   writeln('a' - 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' and 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' xor 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' or 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' * 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' shl 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln('a' shr 'b');
// CHECK: [[@LINE-1]]:16: Error: Types for binary operation should not be CHARACTER
   writeln(3.7 shr 1);
// CHECK: [[@LINE-1]]:16: Error: Expression must be integral types on both sides
   writeln(3.7 xor 5); 
// CHECK: [[@LINE-1]]:16: Error: Expression must be integral types on both sides
end.
