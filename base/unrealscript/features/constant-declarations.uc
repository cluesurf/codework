class RetryPolicy extends Object;

const MAX_RETRIES = 3;

function int TotalAttempts(int Extra) {
    return MAX_RETRIES + Extra;
}

function int Run() {
    return TotalAttempts(2);
}
