defmodule StormfulWeb.SensicalCard do
  use Phoenix.Component
  import StormfulWeb.CoreComponents

  @doc """
  Renders a sensical card with consistent styling and animations.

  ## Examples

      <.sensical_card 
        title="My Sensical" 
        href="/sensicality/123" 
        variant="starred" 
      />
      
      <.sensical_card 
        title="Another Sensical" 
        href="/sensicality/456" 
        variant="regular" 
      />
  """

  attr :title, :string, required: true
  attr :href, :string, required: true
  attr :variant, :string, default: "regular", values: ~w(starred regular)
  attr :icon, :string, default: nil
  attr :class, :string, default: ""

  def sensical_card(assigns) do
    ~H"""
    <.link
      navigate={@href}
    >
      <div class="bg-orange-600 text-black p-2 rounded-md relative hover:bg-orange-900 hover:text-white text-nowrap">
        <div class="absolute left-0 top-0 w-full h-full from-orange-400/10 bg-gradient-to-r bg-orange/40"></div>
        <h3>
          {@title}
        </h3>
      </div>
    </.link>
    """
  end
end
