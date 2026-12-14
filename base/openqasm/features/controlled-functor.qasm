OPENQASM 3.0;
include "stdgates.inc";

qubit controlZero;
qubit targetZero;
ctrl @ x controlZero, targetZero;

qubit controlOne;
qubit targetOne;
x controlOne;
ctrl @ x controlOne, targetOne;

bit resZero = measure targetZero;
bit resOne = measure targetOne;
