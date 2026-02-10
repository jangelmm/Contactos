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

  rescue Errno::ENOENT => e
    puts "Error - archivo no encontrado: #{e.message}"
    []
  end

  def escribir contactos, ruta
    CSV.open(ruta, "w") do | csv |
      csv << ["nombre", "telefono", "email"]

      contactos.each do |c| 
        csv << [c.nombre, c.telefono, c.email]
      end
    end

    return true
  rescue Errno::ENOENT => e
    puts "Error - ruta/nombre no valida: #{e.message}"
  end
end