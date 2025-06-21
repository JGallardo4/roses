class Pages::Home < Pages::Base
  def page_title = "Home | "

  def layout = ApplicationLayout

  def view_template(&)
    div(class: [("width-container"),
                ("home-container")]) do

      article(class: "copy") do
        h1(class: "page-title") do
          "Xolux Web Development"
        end
        p do
          "Innovative, premium design. Memorable online experiences"
        end
        p do
          "Tell us about your project to get started today"
        end

        a(
          href: contact_path,
          class: [("link"), ("ui-font")]) do
          ">> Get in touch <<"
        end

        h2 { "Web Design & Development for Artists and Small Businesses" }

        p do
          "Imagine a website that perfectly captures your brand, tells your story, and helps you achieve your business goals."
        end
        p do
          "At Xolux Web Development, we turn that vision into reality."
        end
        p do
          "We understand that artists and small businesses have unique needs, and we tailor our services to meet those specific requirements."
        end
        p do
          "Whether you need a simple portfolio website or a complex e-commerce platform, we have the skills and experience to deliver exceptional results."
        end
        ul do
          li do
            "Custom Design: We don't use templates. Your website will be uniquely designed to reflect your brand."
          end
          li do
            "Mobile-Friendly: Your website will look great and function perfectly on all devices."
          end
          li do
            "SEO Optimized: We'll help you get found on search engines."
          end
          li do
            "Ongoing Support: We're here to help you maintain and update your website."
          end
        end
      end
    end
  end
end
