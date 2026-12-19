require "test_helper"

# Pages in languages other than English: a missing word comes from English,
# Rails' own words come in each language, and the settings page's default
# language is the one pages use.
class I18nTest < ActionDispatch::IntegrationTest
  teardown { I18n.locale = I18n.default_locale }

  test "an edit page works for a user whose language has none of Radiant's words" do
    user = login_as(:admin)
    user.update!(locale: "nl")
    get edit_admin_user_path(users(:existing))
    assert_response :success
    assert_select "html[lang=nl]"
    assert_select "p.updated_line", /on/ # the English timestamp format
    assert_no_match(/translation missing/i, response.body)
  end

  test "Rails' own words come in each language" do
    I18n.with_locale(:nl) do
      assert_equal "maart", I18n.t("date.month_names")[3]
      assert_equal "moet opgegeven zijn", I18n.t("errors.messages.blank")
    end
  end

  test "the settings page's default language is the site's" do
    # Stored without the setting's check: Radiant's tests install no Dutch
    # language pack, so the settings page wouldn't offer it.
    Radiant::Config.find_or_initialize_by(key: "defaults.locale").tap { _1[:value] = "nl" }.save!(validate: false)
    Radiant::Config["default_locale"] = "en"
    login_as(:existing).update!(locale: "")
    get admin_pages_path
    assert_select "html[lang=nl]"
  end

  test "default_locale is still read when the settings page's is blank" do
    Radiant::Config["defaults.locale"] = ""
    Radiant::Config["default_locale"] = "nl"
    login_as(:existing).update!(locale: "")
    get admin_pages_path
    assert_select "html[lang=nl]"
  end

  test "the settings page offers the installed languages for the default language" do
    login_as(:admin)
    get edit_admin_configuration_path
    assert_select "select[name='config[defaults.locale]'] option", text: "English"
  end
end
