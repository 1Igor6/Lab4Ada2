with Ada.Text_IO; use Ada.Text_IO;

procedure Philosophers2 is

   protected type Fork is
      entry Grab;
      procedure Release;
   private
      Is_Free : Boolean := True;
   end Fork;

   protected body Fork is
      entry Grab when Is_Free is
      begin
         Is_Free := False;
      end Grab;

      procedure Release is
      begin
         Is_Free := True;
      end Release;
   end Fork;

   -- Менеджер токенів, що видає максимум 2 дозволи
   protected type Token_Manager is
      entry Get_Token;
      procedure Return_Token;
   private
      Active_Tokens : Integer := 0;
   end Token_Manager;

   protected body Token_Manager is
      entry Get_Token when Active_Tokens < 2 is
      begin
         Active_Tokens := Active_Tokens + 1;
      end Get_Token;

      procedure Return_Token is
      begin
         Active_Tokens := Active_Tokens - 1;
      end Return_Token;
   end Token_Manager;

   Forks : array (0 .. 4) of Fork;
   Tokens : Token_Manager; 

   task type Philosopher (Id : Integer);

   task body Philosopher is
      Right_Fork : Integer := Id;
      Left_Fork  : Integer := (Id + 1) mod 5;
   begin
      for I in 1 .. 10 loop
         Put_Line ("Philosopher " & Integer'Image(Id) & " is thinking " & Integer'Image(I) & " times");

         Tokens.Get_Token;

  
         Forks(Right_Fork).Grab;
         Forks(Left_Fork).Grab;
         
         Put_Line ("Philosopher " & Integer'Image(Id) & " is eating " & Integer'Image(I) & " times");
         
         Forks(Left_Fork).Release;
         Forks(Right_Fork).Release;

         Tokens.Return_Token;
      end loop;
   end Philosopher;

   P0 : Philosopher(0);
   P1 : Philosopher(1);
   P2 : Philosopher(2);
   P3 : Philosopher(3);
   P4 : Philosopher(4);

begin
   null;
end Philosophers2;