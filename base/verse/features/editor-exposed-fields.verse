using { /Fortnite.com/Devices }

player_node := class(creative_device):
    @editable_slider(float):
        MinValue := option{0.0}
        MaxValue := option{20.0}
    MoveSpeed : float = 5.0

    ReadMoveSpeed() : float =
        # Returns 5.0 by default or the UEFN inspector override (e.g. 12.5).
        MoveSpeed
