defmodule ToyRobot.Simulation do
  defstruct table: %ToyRobot.Table{}, robot: nil

  def place(%__MODULE__{table: table} = sim, x, y, facing) do
    if ToyRobot.Table.valid_position?(table, {x, y}) do
      %{sim | robot: ToyRobot.Robot.place(x, y, facing)}
    else
      sim
    end
  end

  def move(%__MODULE__{table: table, robot: nil} = sim), do: sim
  def move(%__MODULE__{table: table, robot: robot} = sim) do
    new_robot = ToyRobot.Robot.move(robot)
    if ToyRobot.Table.valid_position?(table, {new_robot.x, new_robot.y}) do
      %{sim | robot: new_robot}
    else
      sim
    end
  end

  def left(%__MODULE__{robot: nil} = sim), do: sim
  def left(%__MODULE__{robot: robot} = sim), do: %{sim | robot: ToyRobot.Robot.left(robot)}

  def right(%__MODULE__{robot: nil} = sim), do: sim
  def right(%__MODULE__{robot: robot} = sim), do: %{sim | robot: ToyRobot.Robot.right(robot)}

  def report(%__MODULE__{robot: nil}), do: "Robô não posicionado"
  def report(%__MODULE__{robot: %ToyRobot.Robot{x: x, y: y, facing: f}}),
    do: "O robô está atualmente em (#{x},#{y}) e está voltado para o #{String.upcase(to_string(f))}"
end
