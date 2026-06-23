require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "es válido con email y contraseña" do
    user = User.new(email: "ana@example.com", password: "secret123")
    assert user.valid?, "Debería ser válido pero dio: #{user.errors.full_messages.inspect}"
  end

  test "no es válido sin email" do
    user = User.new(email: nil, password: "secret123")
    assert_not user.valid?
    assert_includes user.errors[:email], "can't be blank"
  end

  test "el email debe ser único" do
    User.create!(email: "ana@example.com", password: "secret123")
    duplicado = User.new(email: "ana@example.com", password: "otra12345")
    assert_not duplicado.valid?
  end

  test "no es valido con email de formato invalido" do
    user = User.new(email: "esto-no-es-un-email", password: "secret123")
    assert_not user.valid?
    assert_includes user.errors[:email], "is invalid" 
  end

end
