with Ada.Unchecked_Deallocation;

procedure Affine_Ownership with SPARK_Mode => On is
   type Ticket is record
      Id : Positive;
   end record;

   type Ticket_Ptr is access Ticket;

   procedure Free is new Ada.Unchecked_Deallocation (Ticket, Ticket_Ptr);

   procedure Redeem (Item : in out Ticket_Ptr; Code : out Positive) with
      Pre  => Item /= null,
      Post => Item = null and then Code = Item.Id'Old
   is
   begin
      Code := Item.Id;
      Free (Item);
   end Redeem;

   function Receipt (Code : Positive) return String is
      Raw : constant String := Positive'Image (Code);
   begin
      return "redeemed-" & Raw (Raw'First + 1 .. Raw'Last);
   end Receipt;

   Active : Ticket_Ptr := new Ticket'(Id => 42);
   Unused : Ticket_Ptr := new Ticket'(Id => 99);
   Moved  : Ticket_Ptr := Active;
   Code   : Positive;
begin
   -- Reading Active.Id after moving Active into Moved is rejected by SPARK.
   Redeem (Moved, Code);
   Free (Unused);
   pragma Assert (Receipt (Code) = "redeemed-42" and then Moved = null);
end Affine_Ownership;
