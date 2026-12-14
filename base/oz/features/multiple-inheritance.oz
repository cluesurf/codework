local
   class Printable
      meth printLabel($)
         "label"
      end
   end
   class Serializable
      meth toBytes($)
         [1 2]
      end
   end
   class Document from Printable Serializable
      meth init
         skip
      end
   end
   Doc = {New Document init}
in
   {System.showInfo {Doc printLabel($)}}
   {System.show {Doc toBytes($)}}
end
