local
   Weak = {WeakDictionary.new _}
   Tail = node(value:"tail" next:{NewCell nil})
   Middle = node(value:"middle" next:{NewCell Tail})
   Head = node(value:"head" next:{NewCell Middle})
   Next1
   Next2
in
   local
      OrphanANext = {NewCell nil}
      OrphanA = node(value:"a" next:OrphanANext)
      OrphanB = node(value:"b" next:{NewCell OrphanA})
   in
      OrphanANext := OrphanB
      {WeakDictionary.put Weak orphanA OrphanA}
      {WeakDictionary.put Weak orphanB OrphanB}
   end
   {System.gcDo}
   Next1 = @(Head.next)
   Next2 = @(Next1.next)
   {System.showInfo Next2.value}
   {System.show {WeakDictionary.member Weak orphanA}}
   {System.show {WeakDictionary.member Weak orphanB}}
end
