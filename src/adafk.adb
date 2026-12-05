with Ada.Command_Line;
with Ada.Exceptions;
with Ada.Text_IO;
with Exceptions;

procedure Adafk is
   --  use this package to read the filename from the command line
   use Ada.Command_Line;
   use Ada.Text_IO;
   InputFile : File_Type;

begin
   if Argument_Count /= 1 then
      Ada.Text_IO.Put_Line ("Usage: adafk <Path_to_brainfuck_file>");
      Set_Exit_Status (1);
      return;
   end if;

   declare
      FilePath : constant String := Argument (1);
   begin
      Open (InputFile, In_File, FilePath);
   exception
      when Name_Error =>
         raise Exceptions.File_Not_Found with "File not found: " & FilePath;
      when Use_Error | Device_Error =>
         raise Exceptions.Unable_To_Open_File
           with "Unable to open file: " & FilePath;
   end;

   loop
      exit when End_Of_File (InputFile);
      declare
         C : Character;
      begin
         Get_Immediate (InputFile, C);
         Put (C);
      end;
   end loop;
   New_Line;
   Close (InputFile);

exception
   when Error : Exceptions.File_Not_Found =>
      Put_Line ("Error: " & Ada.Exceptions.Exception_Message (Error));
      Set_Exit_Status (1);
   when Error : Exceptions.Unable_To_Open_File =>
      Put_Line ("Error: " & Ada.Exceptions.Exception_Message (Error));
      Set_Exit_Status (1);
end Adafk;
