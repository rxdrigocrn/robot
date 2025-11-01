defmodule ToyRobot.Table do
  defstruct width: 5, height: 5

  def valid_position?(%ToyRobot.Table{width: w, height: h}, {x, y}) do
    x >= 0 and y >= 0 and x < w and y < h
  end
end
    