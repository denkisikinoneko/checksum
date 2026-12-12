package body Checksum.Adler is

   --  Adapted from https://github.com/madler/zlib/blob/develop/adler32.c

   Base : constant Unsigned_32 := 65521;

   --  The most bytes that can be summed before Sum_2 could pass 2**32 - 1
   --  (NMAX in zlib), so the reduction modulo Base can wait that long.
   Max_Run : constant := 5552;

   procedure Update_Adler (Adler : in out Unsigned_32; Data : Byte_Array)
   is
      Sum_1 : Unsigned_32 := Adler and Full_16;
      Sum_2 : Unsigned_32 := Shift_Right (Adler, 16) and Full_16;
      Run   : Natural := 0;
   begin
      for Byte of Data loop
         Sum_1 := @ + Unsigned_32 (Byte);
         Sum_2 := @ + Sum_1;
         Run := Run + 1;
         if Run = Max_Run then
            Sum_1 := @ rem Base;
            Sum_2 := @ rem Base;
            Run := 0;
         end if;
      end loop;

      Adler := (Sum_1 rem Base) or Shift_Left (Sum_2 rem Base, 16);
   end Update_Adler;

end Checksum.Adler;
