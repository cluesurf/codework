def run_two_step_fiber
  worker = Fiber.new do
    Fiber.yield "step1"
    Fiber.yield "step2"
  end

  [worker.resume, worker.resume]
end

p run_two_step_fiber
