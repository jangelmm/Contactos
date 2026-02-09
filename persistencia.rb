require 'csv'
require_relative 'contacto'

class Persistencia
  attr_accessor :ruta

  def initialize
  end

  def leer(ruta)
    contactos = []

    CSV.foreach(ruta, headers: true) do |row|
      contacto = Contacto.new(
        row["nombre"],
        row["telefono"],
        row["email"]
      )    
      contactos << contacto
    end  

    return contactos
  end

  def escribir contactos, ruta
    CSV.open(ruta, "w") do | csv |
      csv << ["nombre", "telefono", "email"]

      contactos.each do |c| 
        csv << [c.nombre, c.telefono, c.email]
      end
    end

    return true
  end
end