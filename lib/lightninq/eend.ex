defmodule LightninQ.EEnd do
  @moduledoc """
  LightninQ is our in-house Queue system, that is kinda work in progress, so yea u can move along or contribute

  also, Eend means ExposedEnd
  """
  use Agent

  def start_link(initial_value) do
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")

    IO.puts("some stuff be happening")
    IO.puts("queue is out for now")
    IO.puts("older code was ai slop, i wanna make a proper one by myself")
    IO.puts("for now there be no queue, i am learning and developing it")
    IO.puts("idk who i be writing this to tho :D aint no one using this app")

    IO.puts(
      "whatever, if u want the older approach u can go back to 96cfa8c90d3b3f1ddde13374d94c1aaa0b124c54"
    )

    IO.puts("then idk, fork and stuff")

    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")
    IO.puts("BEHOLD")

    Agent.start_link(fn -> initial_value end, name: __MODULE__)
  end
end
