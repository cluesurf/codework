# Run with: cwltool --cachedir ./state charge-and-ship.cwl
cwlVersion: v1.2
class: Workflow
inputs:
  order_id: string
outputs:
  status:
    type: string
    outputSource: ship_step/combined
steps:
  charge_step:
    run: charge.cwl
    in: { order_id: order_id }
    out: [charged_state]
  ship_step:
    run: ship.cwl
    in: { prev_state: charge_step/charged_state }
    out: [combined]
