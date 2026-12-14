script vehicle
    property wheels : 4
    on describe()
        return (my wheels as text) & " wheels"
    end describe
end script

script bike
    property parent : vehicle
    property wheels : 2
end script

return {vehicle's describe(), bike's describe()}
