# frozen_string_literal: true

require_relative "term_customizer/version"
require_relative "term_customizer/engine"
require_relative "term_customizer/admin"
require_relative "term_customizer/admin_engine"
require_relative "term_customizer/context"

module Decidim
  module TermCustomizer
    # In case you want to customize the context detection for the jobs,
    # configure your own context resolver.
    mattr_accessor :job_context_class, default: Decidim::TermCustomizer::Context::JobContext

    # In case you want to customize the context detection for the controllers
    # and views, configure your own context resolver.
    mattr_accessor :controller_context_class, default: Decidim::TermCustomizer::Context::ControllerContext

    autoload :Current, "decidim/term_customizer/current"
    autoload :I18nBackend, "decidim/term_customizer/i18n_backend"
    autoload :Import, "decidim/term_customizer/import"
    autoload :Loader, "decidim/term_customizer/loader"
    autoload :PluralFormsForm, "decidim/term_customizer/plural_forms_form"
    autoload :PluralFormsManager, "decidim/term_customizer/plural_forms_manager"
    autoload :Resolver, "decidim/term_customizer/resolver"
    autoload :TranslationDirectory, "decidim/term_customizer/translation_directory"
    autoload :TranslationImportCollection, "decidim/term_customizer/translation_import_collection"
    autoload :TranslationParser, "decidim/term_customizer/translation_parser"
    autoload :TranslationSerializer, "decidim/term_customizer/translation_serializer"
    autoload :TranslationStore, "decidim/term_customizer/translation_store"

    EMPTY_HASH = {}.freeze

    def self.loader
      Current.loader
    end

    def self.loader=(loader)
      Current.loader = loader
    end

    def self.manifests
      Decidim.participatory_space_manifests + [Decidim.find_resource_manifest(:participatory_process_group)]
    end
  end
end
