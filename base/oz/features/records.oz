local
   fun {FormatBook Book}
      {VirtualString.toString
       Book.title # " (" # Book.pages # " pages)"}
   end
   Classic = book(title:"SICP" pages:657)
in
   {System.showInfo {FormatBook Classic}}
end
