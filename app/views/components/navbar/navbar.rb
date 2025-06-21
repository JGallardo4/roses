class Components::Navbar < Components::Base
  include Phlex::Rails::Helpers::CurrentPage

  def view_template(&)
    div(class: [
      ("navbar"),
      ("ui-font"),
      ("width-container") ]) do
      div(class: "navbar__content") do
        a(href: root_path, class: "navbar__logo") do
          inline_svg_tag(
            "logo/logo_with_stroke.svg",
            class: "logo",
            alt: "",
            id: "top",
            role: "img",
            width: "200",
            height: "auto")
        end
      end
      details(class: [ ("table_of_contents"),
                       ("navbar__links"),
                       ("width-container") ]) do
        summary do
          "Menu"
        end

        nav do
          ul do
            li do
              a(
                href: root_path,
                class: [
                  ("ui-link"),
                  ("ui-link--current-page" if current_page?(root_path))
                ]) { "Home" }
            end
            li do
              a(
                href: articles_path,
                class: [
                  ("ui-link"),
                  ("ui-link--current-page" if current_page?(articles_path))
                ]) { "Blog" }
            end
            li do
              a(
                href: about_path,
                class: [
                  ("ui-link"),
                  ("ui-link--current-page" if current_page?(about_path))
                ]) { "About" }
            end
            li do
              a(
                href: contact_path,
                class: [
                  ("ui-link"),
                  ("ui-link--current-page" if current_page?(contact_path))
                ]) { "Contact" }
            end
          end
        end
      end
    end
  end
end
