package main

import "fmt"

func chargeAndShip(orderID int, checkpoints map[string]string, charges *int) string {
	chargeKey := fmt.Sprintf("%d:charge", orderID)
	charged, ok := checkpoints[chargeKey]
	if !ok {
		*charges++
		charged = "charged"
		checkpoints[chargeKey] = charged
	}
	shipKey := fmt.Sprintf("%d:ship", orderID)
	checkpoints[shipKey] = "shipped"
	return charged + "->" + checkpoints[shipKey]
}

func main() {
	checkpoints := map[string]string{}
	charges := 0
	chargeAndShip(101, checkpoints, &charges)
	status := chargeAndShip(101, checkpoints, &charges)
	fmt.Println(charges, status)
}
