defmodule StormfulWeb.Journaling.JournalLive do
  use StormfulWeb, :live_view

  alias Stormful.Journaling
  alias Stormful.FlowingThoughts
  alias Stormful.ProfileManagement
  alias Phoenix.LiveView.JS

  @winds_per_scroll 20

  @impl true
  def mount(_params, _session, socket) do
    current_user = socket.assigns.current_user
    user_timezone = ProfileManagement.get_user_timezone(current_user)

    # Get user's profile for greeting phrase
    profile = ProfileManagement.get_or_create_user_profile(current_user)

    journal = Journaling.get_journal_or_create_for_user(current_user.id)

    winds = get_journal_winds_paginated(journal.id, current_user.id, 0)

    # Subscribe to journal updates
    FlowingThoughts.subscribe_to_journal(journal)

    {:ok,
     socket
     |> assign(user_timezone: user_timezone)
     |> assign(journal: journal)
     |> assign(current_user: current_user)
     |> assign(profile: profile)
     |> assign_pagination_state()
     |> assign(winds_loaded: length(winds))
     |> assign(has_more: length(winds) >= @winds_per_scroll)
     |> stream(:winds, winds)}
  end

  @impl true
  def handle_info({:new_wind, wind}, socket) do
    {:noreply,
     socket
     |> stream_insert(:winds, wind, at: 0)}
  end

  # just catch any lol
  def handle_info(_, socket) do
    {:noreply, socket}
  end

  @impl true
  def handle_event("create-tempest-from-wind", %{"wind-id" => wind_id}, socket) do
    current_user = socket.assigns.current_user

    {:ok, tempest} = FlowingThoughts.make_wind_into_tempest(current_user.id, wind_id)

    {:noreply,
     socket
     |> put_flash(:info, "Tempest initialized ⚡")
     |> push_navigate(to: ~p"/sensicality/#{tempest.id}")}
  end

  @impl true
  def handle_event("load-more", _, socket) do
    if socket.assigns.journal && !socket.assigns.loading && socket.assigns.has_more do
      # Set loading state first
      socket = assign(socket, :loading, true)

      current_offset = socket.assigns.winds_loaded
      journal_id = socket.assigns.journal.id
      user_id = socket.assigns.current_user.id

      new_winds = get_journal_winds_paginated(journal_id, user_id, current_offset)

      socket =
        socket
        |> assign(loading: false)
        |> assign(winds_loaded: current_offset + length(new_winds))
        |> assign(has_more: length(new_winds) >= @winds_per_scroll)

      # Add new winds to the stream
      socket =
        Enum.reduce(new_winds, socket, fn wind, acc ->
          stream_insert(acc, :winds, wind)
        end)

      {:noreply, socket}
    else
      {:noreply, socket}
    end
  end

  defp assign_pagination_state(socket) do
    socket
    |> assign(:loading, false)
    |> assign(:has_more, true)
    |> assign(:winds_loaded, 0)
  end

  defp get_journal_winds_paginated(journal_id, user_id, offset) do
    FlowingThoughts.list_winds_by_journal_paginated(journal_id, user_id,
      sort_order: :desc,
      limit: @winds_per_scroll,
      offset: offset
    )
  end
end
