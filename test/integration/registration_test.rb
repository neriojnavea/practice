require "test_helper"

class RegistrationTest < ActionDispatch::IntegrationTest
    test "muestra el formulario de registro" do
        get signup_path
        assert_response :success 
    end
end