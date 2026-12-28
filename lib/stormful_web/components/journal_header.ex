defmodule StormfulWeb.JournalHeader do
  @moduledoc false
  use StormfulWeb, :live_component

  import StormfulWeb.CoreComponents

  def render(assigns) do
    ~H"""
    <div>
      <%!-- Greeting phrase at the top --%>
      <div
        :if={
          assigns[:profile] && @profile && @profile.greeting_phrase && @profile.greeting_phrase != ""
        }
        class="text-center my-4 relative"
      >
        <div class="inline-flex items-center gap-3 px-6 py-3 rounded-2xl">
          <.icon name="hero-bolt" class="w-6 h-6 text-yellow-500" />
          <span class="text-3xl font-bold text-orange-400">
            {@profile.greeting_phrase}
          </span>
        </div>
      </div>

      <div
        :if={
          (assigns[:profile] && @profile) && (!@profile.greeting_phrase || @profile.greeting_phrase == "")
        }
        class="text-center my-4 relative text-xl"
      >
        no greeting phrase for now, you are encouraged to add something @ <.link navigate={~p"/users/profile"} class="text-orange-400 font-bold underline"> the profile</.link>
      </div>
    </div>
    """
  end
end
