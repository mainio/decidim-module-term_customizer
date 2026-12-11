# frozen_string_literal: true

module Decidim
  module TermCustomizer
    # Keeps the loader and the loaded translations separately for each request
    # and job so that the concurrent threads do not use each other's
    # translations. Rails resets these after each request and job.
    class Current < ActiveSupport::CurrentAttributes
      attribute :loader, :translations
    end
  end
end
