# frozen_string_literal: true

module Pages
end

module Components
  extend Phlex::Kit
end

Rails.autoloaders.main.push_dir(
  "#{Rails.root}/app/views/pages",
  namespace: Pages
)

Rails
  .autoloaders
  .main
  .collapse(
    "#{Rails.root}/app/views/pages/*"
  )

Rails.autoloaders.main.push_dir(
  "#{Rails.root}/app/views/components",
  namespace: Components
)

Rails
  .autoloaders
  .main
  .collapse(
    "#{Rails.root}/app/views/components/*"
  )
