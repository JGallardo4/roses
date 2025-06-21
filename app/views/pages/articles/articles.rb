class Pages::Articles < Pages::Base
  def initialize(articles:)
    @articles = articles
    super()
  end

  def page_title = "Blog | "

  def layout = ApplicationLayout

  def view_template(&)
    div(class: [ ("width-container"),
                 ("title-container") ]) do
      div(class: [ ("page-title"), ("prose") ]) do
        h1 do
          "Blog"
        end
      end

      div(class: "list-container") do
        @articles.each do |_article|
          article(class: "article-preview") do
            h1(class: "article-preview__title") do
              a(class: "link", href: url_for(_article)) do
                _article.title
              end
            end

            p(class: "article-preview__date") do
              _article.date_created.strftime("%B %d, %Y")
            end

            unless _article.subtitle == nil
              p(class: "article-preview__subtitle") do
                _article.subtitle
              end
            end
          end
        end
      end
    end
  end
end
