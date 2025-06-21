class PagesController < ApplicationController
  def home
    render Pages::Home.new
  end

  def about
    render Pages::About.new
  end

  def contact
    render Pages::Contact.new
  end
end
