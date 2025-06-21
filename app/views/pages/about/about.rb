class Pages::About < Pages::Base
  def page_title = "About | "

  def layout = ApplicationLayout

  def view_template(&)
    div(class: [ ("width-container"),
                 ("about") ]) do
      h1(class: "page-title") do
        "About"
      end

      article(class: "staff-member") do
        div(class: [ ("header"),
                     ("juan-header") ]) do
          div(class: "info") do
            h2(class: [ ("name"), ("ui-font") ]) do
              "Juan Gallardo"
            end
            p(class: "description") do
              "Owner and lead programmer"
            end
          end
        end

        p do
          "Juan is an experienced Ruby on Rails developer with a flair for CSS and a passion for accessibility."
        end
      end
    end
  end
end
