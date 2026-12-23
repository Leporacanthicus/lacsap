// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program str;

type
   str30 =  string[30];

var 
   str1	: string;
   str2	: string;
   str3	: string;
   str4	: string;
   str5	: string;
   str6	: string;
   str7	: string;
   str8	: string;
   str9	: str30;
   ch	: char;

procedure proc(var str : str30);
begin
   str := 'doremifasole';
end;

begin
   str1 := 'abc';
   str2 := 'def';
   str3 := 'abcdef';

   str5 := str3 + 'ghi';

   str4 := str1 + str2;

   str6 := 'a';

   str6 := str6 + 'b';

   str6 := 't' + str6;

   if str1 + str2 = str3 then
      writeln('same');

   str7 := '';
   for ch := 'A' to 'Z' do
      str7 := str7 + ch;

   str8 := copy(str7, 2, 20);

   proc(str9);

   writeln(str1);
   writeln(str2);
   writeln(str4);
   writeln(str5);
   writeln(str6);
   writeln(str7);
   writeln(str8);
   writeln(length(str8));
   writeln(str9);
end.
// CHECK: same
// CHECK: abc
// CHECK: def
// CHECK: abcdef
// CHECK: abcdefghi
// CHECK: tab
// CHECK: ABCDEFGHIJKLMNOPQRSTUVWXYZ
// CHECK: BCDEFGHIJKLMNOPQRSTU
// CHECK: 20
// CHECK: doremifasole









