// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

contract EnumDemo {
    enum TrafficLight {
        Red,
        Yellow,
        Green
    }

    function nextLight(TrafficLight light) external pure returns (TrafficLight) {
        if (light == TrafficLight.Red) {
            return TrafficLight.Green;
        }
        if (light == TrafficLight.Green) {
            return TrafficLight.Yellow;
        }
        return TrafficLight.Red;
    }
}
