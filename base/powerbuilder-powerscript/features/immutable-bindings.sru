public function long of_next_port ();
constant long PORT = 8080
long ll_next_port

ll_next_port = PORT + 1
// PORT = 9090 is rejected by the compiler because PORT is constant
RETURN ll_next_port
end function
