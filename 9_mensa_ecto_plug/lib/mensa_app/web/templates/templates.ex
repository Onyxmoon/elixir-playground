defmodule MensaApp.Web.Templates do
  require EEx

  # Function to render individual templates
  def render_template(template, assigns) do
    EEx.eval_file("lib/mensa_app/web/templates/#{template}", assigns: assigns)
  end

  # Function to render templates within the layout
  def render(template, assigns \\ %{}) do
    inner_content = render_template(template, assigns)
    assigns = Map.put(assigns, :inner_content, inner_content)
    EEx.eval_file("lib/mensa_app/web/templates/layout.html.eex", assigns: assigns)
  end
end