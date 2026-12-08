// ========================================================
//      PLANTACIONES - modelo completo
// ========================================================

// --------------------------------------------------------
//      Plantas
// --------------------------------------------------------

class Papa {
    method ingreso() = 700

    // Crece en cualquier terreno
    method puedeCrecerEn(terreno) = true
}

class Algodon {
    method ingreso() = 500

    // Solo crece en terrenos ricos
    method puedeCrecerEn(terreno) = terreno.esRico()
}

class ArbolFrutal {
    const precioFruta
    var property edad

    method edadMaximaJoven() = 3
    method esJoven() = edad <= self.edadMaximaJoven()

    method frutasPorTemporada() = 30 + edad * 5

    // Los arboles jovenes no dan fruta, asi que no aportan ingresos
    method ingreso() = if(self.esJoven()) 0 else precioFruta * self.frutasPorTemporada()

    // Solo crece al aire libre
    method puedeCrecerEn(terreno) = terreno.esAireLibre()
}

// Punto 5: es un arbol frutal que cambia solo tres detalles
class PalmeraTropical inherits ArbolFrutal {
    override method edadMaximaJoven() = 5
    override method frutasPorTemporada() = super() * 2

    // Ademas de los requisitos de los otros arboles, solo en terrenos ricos
    override method puedeCrecerEn(terreno) = super(terreno) && terreno.esRico()
}

// --------------------------------------------------------
//      Terrenos
// --------------------------------------------------------

// Superclase: logica comun a todos los terrenos.
// Cada tipo define solo lo que le es propio.
class Terreno {
    const plantas = []

    method maximoPlantas()
    method costoMantenimiento()
    method esRico()
    method esAireLibre()

    // Se accede siempre a los cultivos por este mensaje, porque
    // la terraza los obtiene de sus niveles
    method cultivos() = plantas

    // Punto 3
    method tieneLugar() = self.cultivos().size() < self.maximoPlantas()

    // Punto 2
    method ingresos() = self.cultivos().sum({planta => planta.ingreso()})
    method valorNeto() = self.ingresos() - self.costoMantenimiento()

    // Punto 4
    method plantar(planta) {
        self.validarQueTieneLugar()
        self.validarQuePuedeCrecer(planta)
        self.agregarCultivo(planta)
    }

    method validarQueTieneLugar() {
        if(!self.tieneLugar())
            self.error("El terreno no tiene lugar para mas plantas.")
    }

    method validarQuePuedeCrecer(planta) {
        if(!planta.puedeCrecerEn(self))
            self.error("La planta no puede crecer en este terreno.")
    }

    method agregarCultivo(planta) {
        plantas.add(planta)
    }
}

class CampoAbierto inherits Terreno {
    const metrosCuadrados
    var property riqueza

    override method maximoPlantas() = 4 * metrosCuadrados
    override method costoMantenimiento() = 500 * metrosCuadrados
    override method esRico() = riqueza > 100
    override method esAireLibre() = true
}

class Invernadero inherits Terreno {
    const capacidadMaxima
    var property dispositivo   // se puede reemplazar sin afectar los cultivos

    override method maximoPlantas() = capacidadMaxima
    override method costoMantenimiento() = 50000 + dispositivo.costoMantenimiento(self)

    override method esRico() =
        self.cultivos().size() < capacidadMaxima / 2 || dispositivo.enriqueceLaTierra()

    override method esAireLibre() = false
}

// --------------------------------------------------------
//      Dispositivos del invernadero
// --------------------------------------------------------

class ReguladorNutricional {
    method costoMantenimiento(invernadero) = 200 * invernadero.maximoPlantas()
    method enriqueceLaTierra() = true
}

class Humidificador {
    var property humedad

    method costoMantenimiento(invernadero) = if(humedad <= 30) 1000 else 4500
    method enriqueceLaTierra() = humedad.between(20, 40)
}

class PanelesSolares {
    const cantidadPaneles

    // Reducen el costo: por eso aportan un costo negativo
    method costoMantenimiento(invernadero) = -5000 * cantidadPaneles
    method enriqueceLaTierra() = false
}

// --------------------------------------------------------
//      Terraza agricola
// --------------------------------------------------------

// Un nivel es un campo abierto a cierta altura
class NivelDeTerraza {
    const campo
    const property altura

    method factorAltura() =
        if(altura > 1000) 1.5
        else if(altura >= 100) 1.3
        else 0.8

    method costoMantenimiento() = campo.costoMantenimiento() * self.factorAltura()
    method maximoPlantas() = campo.maximoPlantas()
    method tieneLugar() = campo.tieneLugar()
    method cultivos() = campo.cultivos()

    // Arriba de 500 metros siempre es rico
    method esRico() = altura > 500 || campo.esRico()

    method agregarCultivo(planta) {
        campo.agregarCultivo(planta)
    }
}

class TerrazaAgricola inherits Terreno {
    const niveles = []

    override method maximoPlantas() = niveles.sum({nivel => nivel.maximoPlantas()})
    override method costoMantenimiento() = niveles.sum({nivel => nivel.costoMantenimiento()})
    override method esRico() = niveles.all({nivel => nivel.esRico()})
    override method esAireLibre() = true

    // Los cultivos de la terraza son los de cada nivel
    override method cultivos() = niveles.flatMap({nivel => nivel.cultivos()})

    // La planta va al nivel mas elevado entre los que todavia tienen lugar
    override method agregarCultivo(planta) {
        self.nivelMasElevadoConLugar().agregarCultivo(planta)
    }

    method nivelMasElevadoConLugar() =
        niveles.filter({nivel => nivel.tieneLugar()}).max({nivel => nivel.altura()})
}

// --------------------------------------------------------
//      Para probar en la consola
// --------------------------------------------------------
/*
    // ---- Campo abierto, papa y algodon ----
    const campo = new CampoAbierto(metrosCuadrados = 2, riqueza = 120)
    8.times({_ => campo.plantar(new Papa())})
    campo.tieneLugar()                  // false
    campo.valorNeto()                   // 4600 (5600 - 1000)
    campo.plantar(new Papa())           // ERROR: no tiene lugar

    const campoPobre = new CampoAbierto(metrosCuadrados = 1, riqueza = 50)
    campoPobre.plantar(new Algodon())   // ERROR: no es rico

    // ---- Invernadero ----
    const invernadero = new Invernadero(capacidadMaxima = 10, dispositivo = new ReguladorNutricional())
    invernadero.costoMantenimiento()    // 52000 (50000 + 200 * 10)
    invernadero.plantar(new Algodon())  // OK: tiene menos de la mitad ocupada
    invernadero.dispositivo(new PanelesSolares(cantidadPaneles = 3))
    invernadero.costoMantenimiento()    // 35000 (50000 - 15000)
    invernadero.dispositivo(new Humidificador(humedad = 25))
    invernadero.costoMantenimiento()    // 51000
    invernadero.plantar(new ArbolFrutal(precioFruta = 10, edad = 5))   // ERROR: no es aire libre

    // ---- Arboles ----
    new ArbolFrutal(precioFruta = 10, edad = 3).ingreso()      // 0 (es joven)
    new ArbolFrutal(precioFruta = 10, edad = 5).ingreso()      // 550 (10 * 55)
    new PalmeraTropical(precioFruta = 10, edad = 5).ingreso()  // 0 (joven hasta los 5)
    new PalmeraTropical(precioFruta = 10, edad = 6).ingreso()  // 1200 (10 * 120)
    campoPobre.plantar(new PalmeraTropical(precioFruta = 10, edad = 6))   // ERROR: necesita terreno rico

    // ---- Terraza ----
    const terraza = new TerrazaAgricola(niveles = [
        new NivelDeTerraza(campo = new CampoAbierto(metrosCuadrados = 1, riqueza = 50), altura = 50),
        new NivelDeTerraza(campo = new CampoAbierto(metrosCuadrados = 1, riqueza = 150), altura = 600)
    ])
    terraza.maximoPlantas()             // 8
    terraza.costoMantenimiento()        // 1050 (500 * 0.8 + 500 * 1.3)
    terraza.esRico()                    // false (el nivel bajo es pobre)
    terraza.plantar(new Papa())         // va al nivel de 600 metros
    terraza.cultivos().size()           // 1
*/
