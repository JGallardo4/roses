class Pages::Article < Pages::Base
  include Phlex::Rails::Helpers::TimeAgoInWords
  include MarkdownHelper

  def initialize(article:)
    @article = article
    @markdown_article = MarkdownArticle.new(article.content)
    super()
  end

  def page_title = "#{ @article.title } | Blog | "

  def layout = ApplicationLayout

  def view_template(&)
    article(class: [ ("article"),
                     ("prose-font"),
                     ("width-container") ]) do
      header(class: "article__header") do
        a(href: articles_path,
          class: [
            ("link"),
            ("back-link") ]) do
          "← Back to all articles"
        end

        time(
          class: "article__detail",
          datetime: @article
                      .date_created
                      .strftime("%Y-%m")) do
          @article.date_created.strftime("%B %Y")
        end

        br

        time(
          class: "article__detail",
          datetime: @article
                      .date_updated
                      .strftime("%Y-%m")) do
          "Updated on #{@article
                          .date_updated
                          .strftime("%B %Y")}"
        end

        h1(class: "article__title") { @article.title }

        unless @article.subtitle == nil
          p(class: "article__subtitle") do
            @article.subtitle
          end
        end

        address(class: "article__author") do
          @article.author
        end
      end

      details(class: [ ("article__toc"),
                       ("table_of_contents") ]) do
        summary(class: [
          ("article__toc__summary"),
          ("article__detail") ]) do
          "Table of Contents"
        end

        nav(data: { controller: "toc-progress",
                    action:
                      "scroll@window->toc-progress#updateHighlight"
        }) do
          html { @markdown_article.table_of_contents }
        end
      end

      div(class: [ ("article__content"), ("prose") ]) do
        html { @markdown_article.content }
      end
    end
  end
end
