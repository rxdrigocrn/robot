defmodule ToyRobot.Robot do
  defstruct x: 0, y: 0, facing: :north

  def place(x, y, facing), do: %__MODULE__{x: x, y: y, facing: facing}

  def move(%__MODULE__{x: x, y: y, facing: :north} = robot), do: %{robot | y: y + 1}
  def move(%__MODULE__{x: x, y: y, facing: :south} = robot), do: %{robot | y: y - 1}
  def move(%__MODULE__{x: x, y: y, facing: :east} = robot),  do: %{robot | x: x + 1}
  def move(%__MODULE__{x: x, y: y, facing: :west} = robot),  do: %{robot | x: x - 1}

  def left(%__MODULE__{facing: facing} = robot) do
    %{robot | facing: turn_left(facing)}
  end

  def right(%__MODULE__{facing: facing} = robot) do
    %{robot | facing: turn_right(facing)}
  end

  defp turn_left(:north), do: :west
  defp turn_left(:west), do: :south
  defp turn_left(:south), do: :east
  defp turn_left(:east), do: :north

  defp turn_right(:north), do: :east
  defp turn_right(:east), do: :south
  defp turn_right(:south), do: :west
  defp turn_right(:west), do: :north
end
