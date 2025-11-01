    defmodule ToyRobot.CommandInterpreter do
    def parse_file(path) do
        path
        |> File.read!()
        |> String.split("\n", trim: true)
        |> Enum.map(&parse_line/1)
    end

    def parse_line("MOVE"), do: {:move}
    def parse_line("LEFT"), do: {:left}
    def parse_line("RIGHT"), do: {:right}
    def parse_line("REPORT"), do: {:report}
    def parse_line("PLACE " <> rest) do
        case String.split(rest, ",") do
        [x, y, f] ->
            with {x, ""} <- Integer.parse(x),
                {y, ""} <- Integer.parse(y),
                facing <- String.downcase(f) |> String.to_atom(),
                true <- facing in [:north, :south, :east, :west] do
            {:place, x, y, facing}
            else
            _ -> :invalid
            end
        _ -> :invalid
        end
    end
    def parse_line(_), do: :invalid
    end
