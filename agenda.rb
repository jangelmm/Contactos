require_relative 'contacto'
require_relative 'persistencia'

class Agenda
  
  def initialize(contactos)
    @contactos = contactos
    @persistencia = Persistencia.new
    @ruta = "contactos.csv"
  end

  def menu
    leer_informacion

    begin
       puts "■■■■■■■■■■■■■ #{@ruta}\t ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■"
      puts ".:AGENDA:."
      mostrar_contactos
      puts "1. Nuevo\t2. Seleccionar\t3. Importar\t4.Exportar\n5.Salir"
      puts "■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■"
      puts "Selecciona una opcion: "
      opcion = gets.chomp.to_i

      case opcion
      when 1 
        nuevo_contacto
        persistir_informacion
      when 2 
        selec_contacto
        persistir_informacion
      when 3
        importar_informacion
      when 4
        exportar_informacion
      when 5
        puts "Saliendo del sistema..."
      else
        puts "ERROR, Seleccione una opcion valida"
      end
      limpiar_pantalla
    end while opcion != 5
  end

  def nuevo_contacto
    limpiar_pantalla
    puts "\n\nNuevo Contacto"
    puts "-" * 65

    puts "Nombre: "; nombre = gets.chomp
    puts "Telefono: "; telefono = gets.chomp.to_i
    puts "Email: "; email = gets.chomp

    c = Contacto.new(nombre, telefono, email)
    @contactos.push(c)
    limpiar_pantalla
  end

  def editar_contacto(id)
    puts "\n\nEditar Contacto"
    puts "-" * 65

    puts "Nombre: "; nombre = gets.chomp
    puts "Telefono: "; telefono = gets.chomp.to_i
    puts "Email: "; email = gets.chomp

    @contactos[id] = Contacto.new(nombre, telefono, email)

    limpiar_pantalla
  end

  def eliminar_contacto(c)
    @contactos.delete(c)
    puts "Contacto eliminado..."
  end

  def selec_contacto
    puts "Ingrese el ID del usuario: "
    id = gets.chomp.to_i
    limpiar_pantalla

    begin
      contacto = @contactos[id]
      mostrar_contacto contacto,id

      puts "1. Editar\t2. Eliminar\t3.Salir\nSeleccione una opcion valida: "
      opcion = gets.chomp.to_i
      case opcion
      when 1
        editar_contacto(id)
      when 2
        eliminar_contacto(contacto)
        opcion = 3
      when 3
        puts "Cancelando..."
      else
        puts "Error, digite una opcion valida"
      end
      limpiar_pantalla
    end while opcion != 3
  end

  def importar_informacion
    persistir_informacion
  
    loop do
      puts "Digite el nombre del archivo.csv: "
      @ruta = gets.chomp
      break if leer_informacion
    end

    puts "\tGuardando cambios...\n\tCambios Guardados"
  end

  def leer_informacion
    @contactos = @persistencia.leer(@ruta)
    @contactos.any?
  end

  def exportar_informacion

    begin
      puts "Digite el nombre del archivo.csv: "
      @ruta = gets.chomp
    end while !@persistencia.escribir(@contactos,@ruta)

    puts "\tContactos exportados correctamente"
  end

  def persistir_informacion
    @persistencia.escribir @contactos, @ruta
    puts "\tGuardando cambios...\n\tCambios Guardados"
  end

  def mostrar_contactos
    puts "ID\t|Nombre\t\t|Telefono\t|Email\t\t"
    puts "-" * 65
    
    @contactos.each_with_index do |c, i|
      puts "#{i}\t|#{c.nombre}\t\t|#{c.telefono}\t|#{c.email}\t\t"
    end

    puts "-" * 65
  end

  def mostrar_contacto c,id
    puts "ID\t|Nombre\t\t|Telefono\t|Email\t\t\t|"
    puts "-" * 65
    puts "#{id}\t|#{c.nombre}\t\t|#{c.telefono}\t|#{c.email}\t"
    puts "-" * 65
  end

  def limpiar_pantalla
    system(Gem.win_platform? ? "cls" : "clear")
  end

end