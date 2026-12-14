on createOrphanCycle()
    script orphanA
        property link : missing value
    end script
    script orphanB
        property link : missing value
    end script
    set orphanA's link to orphanB
    set orphanB's link to orphanA
end createOrphanCycle

set chain to {name:"head", nextNode:{name:"middle", nextNode:{name:"tail"}}}
createOrphanCycle()
return name of nextNode of nextNode of chain
