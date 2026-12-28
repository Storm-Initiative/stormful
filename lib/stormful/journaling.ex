defmodule Stormful.Journaling do
  @moduledoc """
  The Journaling context.
  """

  import Ecto.Query, warn: false
  alias Stormful.Repo
  alias Stormful.Journaling.Journal
  alias Stormful.FlowingThoughts.Wind

  @doc """
  return the journal or create and return, just return

  ## Examples

      iex> list_journals(user_id)
      [%Journal{}, ...]

  """
  def get_journal_or_create_for_user(user_id) do
    case Repo.one(
           from j in Journal,
             where: j.user_id == ^user_id,
             preload: [winds: ^from(w in Wind, order_by: [desc: w.inserted_at])]
         ) do
      nil ->
        {:ok, journal} =
          %Journal{}
          |> Journal.changeset(%{
            title: "title and stuff, no one seeing it for now",
            user_id: user_id
          })
          |> Repo.insert()

        journal

      journal ->
        journal
    end
  end
end
