"Rulebooks"

The Vault is a room.

The chest is a closed lockable locked openable container in the Vault.

Check opening the chest:
	if the chest is locked:
		say "The chest is locked." instead.

Carry out opening the chest:
	now the chest is open.

Report opening the chest:
	say "You open the chest." instead.

When play begins:
	try opening the chest;
	now the chest is unlocked;
	try opening the chest.
