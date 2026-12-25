defmodule Stormful.Accounts.UserNotifier do
  @moduledoc """
  Handles sending user-related emails.

  This module now supports:
  - Immediate email delivery (using `deliver/3`)

    behold
    here once was some ai slop code, so i fucking nuked em, it will be sync til i implement that myself, properly

  """
  import Swoosh.Email

  alias Stormful.Mailer

  # Delivers the email using the application mailer.
  defp deliver(recipient, subject, body) do
    email =
      new()
      |> to(recipient)
      |> from({"Stormful", StormfulWeb.Endpoint.config(:email_from)})
      |> subject(subject)
      |> text_body(body)

    with {:ok, _metadata} <- Mailer.deliver(email) do
      {:ok, email}
    end
  end

  @doc """
  Deliver instructions to confirm account.
  Now uses background processing for better user experience!
  """
  def deliver_confirmation_instructions(user, url) do
    body = """

    ==============================

    Hey there #{user.email}!!

    So glad to have you on board!

    Welcome to Stormful! Let's dive Into the Storm! 🌩️

    Yea, well; firstly please confirm your account by visiting the URL below:

    #{url}

    If you did not create this account, please ignore this. But please beware that someone is trying to impersonate you!

    If you have any questions, don't hesitate to reach out, right from the email that sent you this message!

    ==============================
    """

    deliver(
      user.email,
      "Confirmation instructions",
      body
    )
  end

  @doc """
  Deliver instructions to reset a user password.
  Now uses background processing for better user experience!
  """
  def deliver_reset_password_instructions(user, url) do
    body = """

    ==============================

    Salutations, #{user.email}!

    Click the link below to reset that old password of yours in a flash:

    #{url}

    If you did not request this change, please ignore this. But please beware that someone is trying to impersonate you!

    If you have any questions, don't hesitate to reach out, right from the email that sent you this message!

    ==============================
    """

    deliver(
      user.email,
      "Reset password instructions",
      body
    )
  end

  @doc """
  Deliver instructions to update a user email.
  Now uses background processing for better user experience!
  """
  def deliver_update_email_instructions(user, url) do
    body = """

    ==============================

    Hey there #{user.email}!

    Use the link below to change your email, and get back to the Storm:

    #{url}

    If you did not request this change, please ignore this. But please beware that someone is trying to impersonate you!

    If you have any questions, don't hesitate to reach out, right from the email that sent you this message!

    ==============================
    """

    deliver(
      user.email,
      "Update email instructions",
      body
    )
  end

  @doc """
  Send a welcome email to new users.
  Uses our queue system with a 5-minute delay for better user experience!
  """
  def deliver_welcome_email(user) do
    body = """

    ==============================

    So, let's begin, #{user.email}!

    First of all, we'd like to say this from the bottom of our hearts:

    Welcome to Stormful! 🎉

    If you have any questions, don't hesitate to reach out!

    Best regards,
    Storm Initiative

    ==============================
    """

    deliver(
      user.email,
      "Welcome to Stormful! 🎉",
      body
    )
  end
end
