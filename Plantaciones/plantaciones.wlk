class Terreno{
    const plantas = []

    method plantas() = plantas
    method cantidadDePlantas() = self.plantas().size()
    method maximoDePlantas() // Lo decide cada terreno
    method costoDeMantenimiento()
    method esAlAireLibre() = true


    method esRico()
    method valorNeto() = self.plantas().sum({planta => planta.ingresos()}) - self.costoDeMantenimiento()
    method tieneLugar() = self.cantidadDePlantas() < self.maximoDePlantas()

    method plantar(planta){
        self.validarLugar()
        self.puedeCrecer(planta)
        self.agregarPlanta(planta)
    }

    method agregarPlanta(planta){
        self.plantas().add(planta)
    }

    // CORREGIDO (error 1): faltaba el if con la condicion negada. Sin el if, el error se lanzaba siempre.
    method validarLugar(){
        if(!self.tieneLugar())
            self.error("No hay lugar en " + self)
    }
    // CORREGIDO (error 1): idem. La condicion es "la planta NO puede crecer aca".
    method puedeCrecer(planta){
        if(!planta.puedeCrecerEn(self))
            self.error("No puede crecer en " + self)
    }
}

class CampoAbierto inherits Terreno{
    var superficie
    var property riqueza
    var sueloRico = 100
    const precioMantenimientoPorSuperficie = 500

    method superficie() = superficie
    method mantenimientoPorSuperficie() = precioMantenimientoPorSuperficie * self.superficie()
    method maximoDePlantasPorSuperficie() = 4

    method sueloRico() = sueloRico
    method riquezaDelSuelo() = riqueza
    method esUnSueloRico() = self.riquezaDelSuelo() > self.sueloRico()

    // CORREGIDO (error 2): eran 4 plantas por m2, no el mantenimiento por la superficie
    override method maximoDePlantas() = self.maximoDePlantasPorSuperficie() * self.superficie()
    override method esRico() = self.esUnSueloRico()

    override method costoDeMantenimiento() = self.mantenimientoPorSuperficie()
}

class Invernadero inherits Terreno{
    const capacidadMaxima
    var property dispositivo
    const montoBase = 50000

    method montoBase() = montoBase

    method tieneMenosDeLaMitad() = self.cantidadDePlantas() < self.maximoDePlantas()/2
    method enriquecedorInstalado() = dispositivo.enriqueceLaTierra()

    
    override method esRico() = self.tieneMenosDeLaMitad() || self.enriquecedorInstalado()
    override method costoDeMantenimiento() = self.montoBase() + dispositivo.costoDelDispositivo(self)
    override method esAlAireLibre() = false
    override method maximoDePlantas() = capacidadMaxima
}

class TerrazaAgricola inherits Terreno{
    const niveles = []

    override method plantas() = niveles.flatMap({nivel => nivel.plantas()}) // Recorre los nivels y suma las plantas en una lista
    override method esRico() = niveles.all({nivel => nivel.nivelRico()})
    override method maximoDePlantas() = niveles.sum({nivel => nivel.maximoDePlantas()}) // Sumatoria de numero de plantas total
    override method costoDeMantenimiento() = niveles.sum({nivel => nivel.costoDeMantenimiento()})

    // NUEVO (error 6): la planta va al nivel mas elevado entre los que todavia tienen lugar
    override method agregarPlanta(planta){
        self.nivelMasElevadoConLugar().agregarPlanta(planta)
    }

    method nivelMasElevadoConLugar() = niveles.filter({nivel => nivel.tieneLugar()}).max({nivel => nivel.altura()})
}

class NivelDeTerraza{
    const altura                        // Altura del campo
    const alturaEstablecida = 500       // Altura para saber si un campo es rico o no
    const campo                         // Campo abierto


    method factorDeAltura() = 
        if(self.altura() > 1000)
            1.5
        else if(self.altura().between(100, 1000))
            1.3     // CORREGIDO (error 3): entre 100 y 1000 metros el factor es 1.3 (antes decia 1.5)
        else
            0.8

    method maximoDePlantas() = campo.maximoDePlantas()
    method tieneLugar() = campo.tieneLugar()
    method plantas() = campo.plantas()
    method costoDeMantenimiento() = self.factorDeAltura() * campo.costoDeMantenimiento()
    
    method alturaEstablecida() = alturaEstablecida
    method altura() = altura
    method esMuyAlto() = self.altura() > self.alturaEstablecida()

    method nivelRico() = self.esMuyAlto() || campo.esRico() // Si no es muy alto, el campo debe ser rico para que se cumpla

    method agregarPlanta(planta){
        campo.agregarPlanta(planta)
    }

}

class ReguladorNutricional{
    const monto = 200


    method enriqueceLaTierra() = true
    method monto() = monto

    method costoDelDispositivo(invernadero) = self.monto() * invernadero.maximoDePlantas()
}

class Humidificador{
    var humedad

    method humedad() = humedad
    method valorHumedad() = 30

    method costoDelDispositivo(invernadero) = if(self.humedad() <= self.valorHumedad()) 1000 else 4500
    method enriqueceLaTierra() = self.humedad().between(20, 40)
}

class PanelSolar{
    const monto = 5000
    var cantidad

    method monto() = monto
    method cantidad() = cantidad

    method costoDelDispositivo(invernadero) = -(self.monto() * self.cantidad())

}

// CORREGIDO (error 4): cada objeto Planta es UNA sola planta.
// Antes tenia una cantidad ("plantas"), un "ingresos" sin usar y un precioUnitario compartido,
// y un terreno con 1 objeto de 100 papas contaba como 1 planta para tieneLugar().
class Planta{
    method ingresos()
    method puedeCrecerEn(terreno)
}

object papa inherits Planta{
    override method ingresos() = 700
    override method puedeCrecerEn(terreno) = true
}

object algodon inherits Planta{
    override method ingresos() = 500
    override method puedeCrecerEn(terreno) = terreno.esRico()
}

class ArbolFrutal inherits Planta{
    const precioFruta       // CORREGIDO (error 4): faltaba el precio de la fruta (el 30 es la base de frutas, no un precio)
    var edad

    method edad() = edad
    method precioFruta()

    // CORREGIDO (error 4): "madurez" pasa de atributo a metodo para que la palmera lo pueda redefinir
    method madurez() = 3

    method esArbolViejo() = self.edad() > self.madurez()

    // NUEVO (error 4): se separa de los ingresos porque la palmera dobla las frutas
    method frutasPorTemporada() = 30 + self.edad() * 5

    // CORREGIDO (error 4): ingresos = precio de la fruta * frutas por temporada.
    // Antes: formula incorrecta y if sin else (los arboles jovenes devolvian nada en vez de 0).
    override method ingresos() = if(self.esArbolViejo()) self.precioFruta() * self.frutasPorTemporada() else 0

    override method puedeCrecerEn(terreno) = terreno.esAlAireLibre()
}

// NUEVO (punto 5): la palmera es un arbol frutal que cambia solo tres cosas
class PalmeraTropical inherits ArbolFrutal{
    // Es joven hasta los 5 anios
    override method madurez() = 5

    // Da el doble de frutas que los arboles normales
    override method frutasPorTemporada() = super() * 2

    // Ademas de los requisitos de los otros arboles (aire libre), solo crece en terrenos ricos
    override method puedeCrecerEn(terreno) = super(terreno) && terreno.esRico()
}

// --------------------------------------------------------
//      NUEVO: para probar en la consola
// --------------------------------------------------------
/*
    // ---- Campo abierto y papa ----
    const campo = new CampoAbierto(superficie = 2, riqueza = 120)
    8.times({_ => campo.plantar(new Papa())})
    campo.tieneLugar()                  // false (el maximo es 8: 4 por m2)
    campo.valorNeto()                   // 4600  (5600 - 1000 de mantenimiento)
    campo.plantar(new Papa())           // ERROR: no hay lugar

    // ---- Algodon en un campo pobre ----
    const campoPobre = new CampoAbierto(superficie = 1, riqueza = 50)
    campoPobre.plantar(new Algodon())   // ERROR: no puede crecer (no es rico)

    // ---- Invernadero y dispositivos ----
    const invernadero = new Invernadero(capacidadMaxima = 10, dispositivo = new ReguladorNutricional())
    invernadero.costoDeMantenimiento()  // 52000  (50000 + 200 * 10)
    invernadero.plantar(new Algodon())  // OK: menos de la mitad ocupada, es rico
    invernadero.dispositivo(new PanelSolar(cantidad = 3))
    invernadero.costoDeMantenimiento()  // 35000  (50000 - 15000)
    invernadero.dispositivo(new Humidificador(humedad = 25))
    invernadero.costoDeMantenimiento()  // 51000  (50000 + 1000)
    invernadero.plantar(new ArbolFrutal(precioFruta = 10, edad = 5))  // ERROR: no es al aire libre

    // ---- Arboles y palmera ----
    new ArbolFrutal(precioFruta = 10, edad = 3).ingresos()       // 0     (es joven)
    new ArbolFrutal(precioFruta = 10, edad = 5).ingresos()       // 550   (10 * 55)
    new PalmeraTropical(precioFruta = 10, edad = 5).ingresos()   // 0     (joven hasta los 5)
    new PalmeraTropical(precioFruta = 10, edad = 6).ingresos()   // 1200  (10 * 120)
    campoPobre.plantar(new PalmeraTropical(precioFruta = 10, edad = 6))  // ERROR: necesita terreno rico

    // ---- Terraza agricola ----
    const terraza = new TerrazaAgricola(niveles = [
        new NivelDeTerraza(altura = 50,  campo = new CampoAbierto(superficie = 1, riqueza = 50)),
        new NivelDeTerraza(altura = 600, campo = new CampoAbierto(superficie = 1, riqueza = 150))
    ])
    terraza.maximoDePlantas()           // 8
    terraza.costoDeMantenimiento()      // 1050  (500 * 0.8 + 500 * 1.3)
    terraza.esRico()                    // false (el nivel de 50 m es pobre)
    terraza.plantar(new Papa())         // va al nivel de 600 m
    terraza.plantas().size()            // 1
*/
