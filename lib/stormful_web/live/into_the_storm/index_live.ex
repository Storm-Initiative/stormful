defmodule StormfulWeb.IntoTheStorm.IndexLive do
  alias Stormful.Starring
  alias Stormful.Sensicality
  use StormfulWeb, :live_view
  import StormfulWeb.SensicalCard
  import StormfulWeb.StormButton

  # Egemendir irmaga Katyusha, etkisi sarsilmaz uzere

  def mount(_params, _session, socket) do
    sensicalities = Sensicality.list_sensicals(socket.assigns.current_user.id)
    starred_sensicalities = Starring.list_starred_sensicals(socket.assigns.current_user.id)

    button_texts = [
      "lets fucking go",
      "new sensical",
      "a new beginning for sure",
      "well isnt this grand? a new sensical :P",
      "hello everynyan, new sensical? senk you",
      "new new new new new new new cuz why not?",
      "sensical? new? where? so i can avoid it idk?",
      "new sensical? in this economy?!",
      "oh shit, we cooking once more?",
      "did i hear u say 'i am sooooo ready to cook once more'?",
      "may this sensical be tha idea that be makin yer one million shillings matey",
      "yarr, yaaaaaarrrr, sensical u say? well let's do it then!",
      "what new sensical? we as the entities already done all that could be done already, please do not speak of this nonsense anymore to us."
    ]

    {:ok,
     socket
     |> assign(sensicalities: sensicalities)
     |> assign(starred_sensicalities: starred_sensicalities)
     |> assign(button_text: Enum.random(button_texts))
     |> assign(page_title: "Sensicality Center")}
  end
end
