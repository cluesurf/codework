version 1.1

workflow charge_and_ship {
  input { String order_id }
  call charge { input: order_id = order_id }
  call ship { input: receipt = charge.status }
  output { String result = ship.outcome }
}

task charge {
  input { String order_id }
  command <<< echo "charged" >>>
  output { String status = read_string(stdout()) }
}

task ship {
  input { String receipt }
  command <<< echo "~{receipt}->shipped" >>>
  output { String outcome = read_string(stdout()) }
}
