require_relative "../helpers"

class PrmdMultiLoaderTest < Minitest::Test
  def test_unknown_extension_reports_a_missing_loader
    error = assert_raises(Prmd::MultiLoader::LoaderNotFound) do
      Prmd::MultiLoader.load_file("schema.unknown")
    end
    assert_includes error.message, ".unknown"
  end

  def test_missing_dependency_of_an_existing_loader_is_not_hidden
    require_loader = lambda do |_path|
      require "prmd_missing_test_dependency"
    end
    Prmd::MultiLoader.stub(:require, require_loader) do
      error = assert_raises(LoadError) { Prmd::MultiLoader.loader(".custom") }
      assert_equal "prmd_missing_test_dependency", error.path
    end
  end
end
