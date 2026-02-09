class Contacto
  attr_accessor :nombre, :telefono, :email

  def initialize(nombre, telefono, email)
    @nombre = nombre
    @telefono = telefono
    @email = email
  end
end