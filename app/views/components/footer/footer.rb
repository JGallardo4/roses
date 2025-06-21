class Components::Footer < Components::Base
  def view_template(&)
    div(class: [ ("footer"),
                 ("ui-font") ]) do
      ul(class: "social-icons") do
        li do
          render IconWithLabel.new(
            image: "icons/mastodon.svg",
            label: "Mastodon",
            url: "https://indieweb.social/@xolux")
        end
        # li do
        #   render IconWithLabel.new(
        #     image: "icons/facebook.svg",
        #     label: "Facebook",
        #     url: "https://www.facebook.com/xolux")
        # end
        li do
          render IconWithLabel.new(
            image: "icons/instagram.svg",
            label: "Instagram",
            url: "https://www.instagram.com/xolux_dev")
        end
        li do
          render IconWithLabel.new(
            image: "icons/email.svg",
            label: "Email",
            url: "mailto:hello@xolux.dev")
        end
        li do
          render IconWithLabel.new(
            image: "icons/google.svg",
            label: "Google",
            url: "https://www.google.com/search?q=xolux+web+development&sca_esv=c9370329d8b01a80&hl=en-CA&gl=ca&sxsrf=AHTn8zrYLad5lOy1PtB1rK_bzdoElmT29g%3A1738988007394&ei=59mmZ9_jF7O80PEPxpHxuAM&ved=0ahUKEwif88uTm7OLAxUzHjQIHcZIHDcQ4dUDCBA&uact=5&oq=xolux+web+development&gs_lp=Egxnd3Mtd2l6LXNlcnAiFXhvbHV4IHdlYiBkZXZlbG9wbWVudDIHECEYoAEYCjIHECEYoAEYCjIHECEYoAEYCkiJSlD6B1jaSHADeAGQAQCYAfwBoAHXFKoBBjMuMTcuMbgBA8gBAPgBAZgCGKACtxXCAgoQABiwAxjWBBhHwgIREC4YgAQYkQIYxwEYigUYrwHCAgsQABiABBixAxiDAcICCBAAGIAEGLEDwgILEC4YgAQYsQMY5QTCAiAQLhiABBiRAhjHARiKBRivARiXBRjcBBjeBBjgBNgBAcICCxAAGIAEGJECGIoFwgIQEAAYgAQYsQMYQxiDARiKBcICChAuGIAEGEMYigXCAg0QLhiABBixAxhDGIoFwgIWEC4YgAQYsQMY0QMYQxiDARjHARiKBcICDhAuGIAEGLEDGNEDGMcBwgINEAAYgAQYsQMYQxiKBcICBRAAGIAEwgIEEAAYA8ICBRAuGIAEwgIcEC4YgAQYsQMYQxiKBRiXBRjcBBjeBBjfBNgBAcICEBAuGIAEGLEDGNEDGMcBGArCAgoQLhiABBixAxgKwgIKEAAYgAQYsQMYCsICBxAAGIAEGArCAg0QLhiABBjHARgKGK8BwgIHEC4YgAQYCsICHxAuGIAEGLEDGNEDGMcBGAoYlwUY3AQY3gQY4ATYAQHCAggQABiABBiiBMICCBAAGKIEGIkFwgIEEAAYHsICBxAAGIAEGA3CAgkQABiABBgKGA3CAgoQLhiABBjlBBgNwgIGEAAYDRgewgIIEAAYChgNGB7CAgUQIRigAcICBRAAGO8FmAMAiAYBkAYIugYGCAEQARgUkgcGNi4xNy4xoAffkAE&sclient=gws-wiz-serp&sei=MdqmZ4DfLI_P0PEPqPqgwA0#")
        end
        li do
          render IconWithLabel.new(
            image: "icons/linkedin.svg",
            label: "LinkedIn",
            url: "https://www.linkedin.com/company/xolux-dev/")
        end
        li do
          render IconWithLabel.new(
            image: "icons/yelp.svg",
            label: "Yelp",
            url: "https://biz.yelp.com/biz_info/uCSN7lmq2v6_ulpDMHKhxQ/")
        end
      end

      a(
        href: "#top",
        class: [
          ("ui-link"),
          ("scroll_to_top") ]) do
        plain "Scroll to top"
      end

      div(class: "footer__content") do
        yield

      end

      div(class: [ ("copyright-credits"), ("prose-font") ]) do
        span do
          plain "© #{Date.current.year} Xolux Web Development. All rights reserved | Site design by Juan Gallardo and "
          a(
            href: "https://www.charltondiaz.com/",
            class: "ui-link") do
            "Charlton Diaz"
          end
        end
      end
    end
  end

  def logo(&)
    a(href: root_path, class: "footer__logo", &)
  end

  def links(&)
    nav(class: "footer__links", &)
  end
end
