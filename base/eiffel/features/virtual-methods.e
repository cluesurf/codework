class ANIMAL
feature
    sound: STRING do Result := "..." end
end

class DOG
inherit ANIMAL redefine sound end
feature
    sound: STRING do Result := "woof" end
end

class CAT
inherit ANIMAL redefine sound end
feature
    sound: STRING do Result := "meow" end
end

class DISPATCH_DEMO
feature
    collect_sounds: ARRAYED_LIST [STRING]
        local
            animals: ARRAY [ANIMAL]
        do
            animals := <<create {DOG}, create {CAT}>>
            create Result.make (2)
            across animals as a loop Result.extend (a.item.sound) end
        end
end
