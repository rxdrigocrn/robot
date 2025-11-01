defmodule ToyRobot.CommandRunner do
  def run(commands) do
    Enum.reduce(commands, %ToyRobot.Simulation{}, fn
      {:place, x, y, f}, sim -> ToyRobot.Simulation.place(sim, x, y, f)
      {:move}, sim -> ToyRobot.Simulation.move(sim)
      {:left}, sim -> ToyRobot.Simulation.left(sim)
      {:right}, sim -> ToyRobot.Simulation.right(sim)
      {:report}, sim ->
        IO.puts(ToyRobot.Simulation.report(sim))
        sim
      _, sim -> sim
    end)
  end
end
