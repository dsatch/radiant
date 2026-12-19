# The site's default language, chosen on the settings page from the
# languages installed (Radiant's own English, and any language pack), as
# Radiant 1 offered it. ApplicationController#site_locale reads it.
Rails.application.config.to_prepare do
  Radiant::Config.definitions["defaults.locale"] = Radiant::Config::Definition.new(
    select_from: -> { Radiant::AvailableLocales.locales },
    allow_blank: true
  )
end
