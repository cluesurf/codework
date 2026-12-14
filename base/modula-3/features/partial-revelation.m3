(* Public interface PublicNode.i3:
   INTERFACE PublicNode;
   TYPE Node <: ROOT;
   END PublicNode.

   Internal interface InternalNode.i3:
   INTERFACE InternalNode;
   IMPORT PublicNode;
   TYPE BaseNode = OBJECT tag: TEXT; END;
   REVEAL PublicNode.Node <: BaseNode;
   END InternalNode. *)
MODULE PublicNode;

IMPORT InternalNode;

REVEAL
  Node = InternalNode.BaseNode BRANDED "PublicNode.Node" OBJECT
    secret: TEXT;
  END;

PROCEDURE Create (tag, secret: TEXT): Node =
BEGIN
  RETURN NEW (Node, tag := tag, secret := secret);
END Create;

BEGIN
  EVAL Create ("base-tag", "internal-only");
END PublicNode.
