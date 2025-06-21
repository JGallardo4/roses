class Pages::Contact < Pages::Base
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::FormWith

  def page_title = "Contact | "

  def layout = ApplicationLayout

  def view_template(&)
    turbo_frame_tag("contact") do
      div(class: [
        ("width-container"),
        ("title-container") ]) do
        div(class: [ ("page-title"), ("prose") ]) do
          h1 { "Contact" }
          p(class: "subtitle") do
            plain "You can also email us directly: "
            a(
              href: "mailto:hello@xolux.dev",
              class: [ ("link"), ("ui-font") ]) do
              "hello@xolux.dev"
            end
          end
        end
        form_with(
          url: new_inquiry_path,
          method: :get,
          scope: :inquiry,
          class: "contact-form"
        ) do
          section(
            class: "contact-form__main",
            data: { controller: "friendly-captcha",
                    friendly_captcha: {
                      sitekey_value: Rails
                                       .application
                                       .credentials
                                       .dig(
                                         :friendly_captcha,
                                         :site_key)
                    }
            }) do
            div(class: "form-field") do
              label(for: "name", class: "ui-font") do
                "Name:"
              end
              input(
                type: "text",
                name: "name",
                id: "name",
                autofocus: true)
            end

            div(class: "form-field") do
              label(for: "email", class: "ui-font") do
                "Email:"
              end
              input(type: "email", name: "email", id: "email")
            end

            input(
              type: "text",
              name: "field1",
              style: "display:none !important",
              tabindex: "-1",
              autocomplete: "off")

            div(class: ("form-field")) do
              label(for: "phone", class: "ui-font") do
                "Phone Number:"
              end
              input(type: "tel", name: "phone", id: "phone")
            end

            div(class: "form-field") do
              label(for: "message", class: "ui-font") do
                "Message:"
              end
              textarea(
                name: "message",
                id: "message",
                placeholder: "Please describe your project here.",
                spellcheck: true)
            end

            div(class: "form-field") do
              div(class: "form__captcha", data: {
                friendly_captcha: {
                  target: "captcha"
                }
              })
            end

            div(class: "form-field") do
              button(
                type: "submit",
                class: "button",
                aria_label: "Please submit anti-robot verification (Captcha)",
                disabled: true,
                data: {
                  controller: "loader-indicator",
                  action: "loader-indicator#showLoader",
                  loader_indicator: {
                    loading_class: "button--loading",
                    loading_text_value: "Sending"
                  },
                  friendly_captcha: { target: "submit" }
                }) {
                p(
                  data: {
                    loader_indicator: {
                      target: "innerText" } }) {
                  "Send"
                }
                div(aria_hidden: "true", class: "loader")
              }
            end
          end
        end
      end
    end
  end
end
