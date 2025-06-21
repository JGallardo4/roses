class ApplicationLayout < Components::Base
  include Phlex::Rails::Layout
  include Phlex::Rails::Helpers::Translate
  include Phlex::Rails::Helpers::AssetPath

  def initialize(page_info)
    @page_info = page_info
  end

  def view_template
    doctype

    html(lang: "en") do
      head do
        title { @page_info.title + t("site.title") }

        meta(
          name: "viewport",
          content: "width=device-width,initial-scale=1")

        meta(
          name: "description",
          content: t("site.description"))

        csp_meta_tag
        csrf_meta_tags

        link(
          rel: "icon",
          href: asset_path("favicons/favicon.ico"),
          sizes: "48x48")

        link(
          rel: "icon",
          href: asset_path("favicons/favicon.svg"),
          type: "image/svg+xml")

        link(
          rel: "apple-touch-icon",
          href: asset_path("favicons/apple-touch-icon.png"))

        stylesheet_link_tag(
          "application",
          data_turbo_track: "reload")
      end

      body {
        header do
          Navbar do |navbar|
            navbar.links do
              a(href: root_path) { "Home" }
              a(href: about_path) { "About" }
              a(href: contact_path) { "Contact" }
              a(href: articles_path) { "Blog" }
            end
          end
        end

        main do
          yield
        end

        footer do
          p { "Footer" }
        end
      }
    end
  end
end
