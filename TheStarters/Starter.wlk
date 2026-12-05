// --------------------------------------------------------
//      Punto 1
// --------------------------------------------------------

class Especie{ // Porpiedad propia de cada Pokemon
    method evolucionarSiCorresponde(pokemon){}
    method puedeEvolucionar()

    method recibirPiedraTrueno(pokemon){
        self.error(pokemon.apodo() + " no evoluciona con Piedra Trueno")
    }
}

class EspecieFinal inherits Especie{ // Maximo de la tabla
    override method puedeEvolucionar() = false
}
class EspecieQueEvoluciona inherits Especie{ // Especies que pueden evolucionar
    const evolucion

    override method puedeEvolucionar() = true
    method evolucionar(pokemon){ pokemon.evolucionarA(evolucion)}
}

class EspecieQueEvolucionaPorNivel inherits EspecieQueEvoluciona{ // Especies que evolucionan dependiendo de su nivel
    const nivelEvolucion

    override method evolucionarSiCorresponde(pokemon){
        if(pokemon.nivel() == nivelEvolucion) self.evolucionar(pokemon)
    }
}

class EspecieQueEvolucionaConPiedra inherits EspecieQueEvoluciona{
    override method recibirPiedraTrueno(pokemon){ self.evolucionar(pokemon)}
}


class Pokemon{
    const property apodo
    var nivel = 1
    var especie
    var salvaje = true

    method especie() = especie
    method nivel() = nivel
    method esSalvaje() = salvaje
    method nivelMaximo() = 100

    method subirDeNivel(){ // Aumenta el nivel del pokemon y lo evoluciona, en caso de ser necesario
        self.puedeSubirDeNivel()
        nivel += 1
        especie.evolucionarSiCorresponde(self)
    }

    method puedeSubirDeNivel(){
        if(self.estaEnNivelMaximo())
            self.error(apodo + " esta en su nivel maximo")
    }
    method evolucionarA(nuevaEspecie){especie = nuevaEspecie}
    method puedeEvolucionar() = especie.puedeEvolucionar()

    // Del Punto2
    method esCapturado() { salvaje = false }

    // Del Punto3
    method estaEnNivelMaximo() = nivel == self.nivelMaximo()
    method ganaCombate(){ // Si gana el combate y no esta en su nivel maximo, le incremento el nivel
        if(!self.estaEnNivelMaximo()) self.subirDeNivel()
    }
    
    // Del Bonus
    method recibirPiedraTrueno(){ especie.recibirPiedraTrueno(self) }

}



const charmander = new EspecieQueEvolucionaPorNivel(evolucion = charmaleon, nivelEvolucion = 16)
const charmaleon = new EspecieQueEvolucionaPorNivel(evolucion = charizard, nivelEvolucion = 36)
const charizard = new EspecieFinal()

const newe = new Pokemon(apodo = "newe", nivel = 5, especie = charmander, salvaje = false)

// --------------------------------------------------------
//      Punto 2
// --------------------------------------------------------

class Pokebola{
    method captura(pokemon) = pokemon.esSalvaje() && self.criterioDeCaptura(pokemon)
    method criterioDeCaptura(pokemon)
}

class Pokeball inherits Pokebola{
    const potencia

    method nivelMaximo() = potencia
    override method criterioDeCaptura(pokemon) = pokemon.nivel() <= self.nivelMaximo()
}

class Superball inherits Pokeball{
    override method nivelMaximo() = super() * 2
}

class Ultraball inherits Pokebola{
    override method criterioDeCaptura(pokemon) = pokemon.puedeEvolucionar()
}

class Masterball inherits Pokebola{
    override method criterioDeCaptura(pokemon) = true
}

class Entrenador{
    const property nombre
    const property mochila = []
    const property equipo = #{}

    method capacidadEquipo() = 6
    method equipoCompleto() = equipo.size() == self.capacidadEquipo()

    method lanzar(pokebola, pokemon){
        self.validarQueTiene(pokebola)
        self.tieneLugarEnElEquipo()
        mochila.remove(pokebola)

        if(pokebola.captura(pokemon)) self.atrapar(pokemon)
    }

    method validarQueTiene(pokebola){ // Valida que tiene la pokebola en la mochila
        if(!mochila.contains(pokebola))
            self.error(nombre + " no tiene esa pokebola en su mochila.")
    }

    method tieneLugarEnElEquipo(){ // Valida que el equipo tenga espacio
        if(self.equipoCompleto())
            self.error(nombre + " tiene el equipo completo.")
    }

    method atrapar(pokemon){ // Accion de atrapar al pokemon
        equipo.add(pokemon)
        pokemon.esCapturado()
    }

// --------------------------------------------------------
//      Punto 3
// --------------------------------------------------------
    const vencidos = #{}

    method desafiar(rival){
        self.puedeCombatir()
        rival.puedeCombatir()

        if(self.nivelDelMasFuerte() >= rival.nivelDelMasFuerte())
            self.ganarContra(rival)
        else
            rival.ganarContra(self)
    }

    method puedeCombatir(){
        if(!self.tienePokemon())
            self.error(nombre + " no puede combatir por falta de Pokemon.")
    }

    method tienePokemon() = !equipo.isEmpty()

    method nivelDelMasFuerte() = self.pokemonMasFuerte().nivel() // Decide el pokemon mas fuerte por nivel
    method pokemonMasFuerte() = equipo.max({pokemon => pokemon.nivel()}) // Busca el pokemon de mayor nivel

    method ganarContra(rival){
        self.pokemonMasFuerte().ganaCombate()
        vencidos.add(rival)
    }

    method vencio(rival) = vencidos.contains(rival)
    method superadoPor(retador) = retador.vencio(self)

// --------------------------------------------------------
//      Punto 4
// --------------------------------------------------------

    var property criterioDeMaestria = campeon

    method equipoTotalmenteEvolucionado() = equipo.all({pokemon => !pokemon.puedeEvolucionar()})

    method cantidadDeVencidos() = vencidos.size()

    method maestroPokemon() = criterioDeMaestria.esMaestro(self)

}

const julian = new Entrenador(nombre = "Julian", equipo = #{newe}, 
                              mochila = [new Pokeball(potencia = 20), new Superball(potencia = 20), new Ultraball()])

class Gimnasio{
    const desafios = []
    method superadoPor(retador) = desafios.all({desafio => desafio.superadoPor(retador)})
}

// Gimnasio de Ciudad Plateada
const geodude = new EspecieFinal()
const onix = new EspecieFinal()

const rocoso = new Pokemon(apodo = "Rocoso", especie = geodude, nivel = 10, salvaje = false)
const campista = new Entrenador(nombre = "Campista", equipo = #{rocoso})

const rocky = new Pokemon(apodo = "Rocky", especie = onix, nivel = 14, salvaje = false)
const liderBrock = new Entrenador(nombre = "Brock", equipo = #{rocky})

const gimnasioPlata = new Gimnasio(desafios = [campista, liderBrock])

// Gimnasio de la Maestra Anil
const gimnasioMaestraAnil = new Gimnasio(desafios = [gimnasioPlata, ash])

const charizardDeAsh = new Pokemon(apodo = "Charizard de Ash", especie = charizard, nivel = 40, salvaje = false)
const ash = new Entrenador(nombre = "Ash", equipo = #{charizardDeAsh})


// --------------------------------------------------------
//      Punto 4
// --------------------------------------------------------

object campeon{
    const gimnasio = gimnasioMaestraAnil
    method esMaestro(entrenador) = gimnasio.superadoPor(entrenador)
}

object criador{
    method esMaestro(entrenador) = entrenador.equipoTotalmenteEvolucionado()
}

object callejero{

    method minimoVencidos() = 10
    method esMaestro(entrenador) = entrenador.cantidadDeVencidos() > self.minimoVencidos()
}

// --------------------------------------------------------
//      Punto Bonus
// --------------------------------------------------------
const pikachu = new EspecieQueEvolucionaConPiedra(evolucion = raichu)
const raichu = new EspecieFinal()


// CONSOLA
/*
    9.times({_ => newe.subirDeNivel()})
    julian.desafiar(campista)
    julian.desafiar(liderBrock)
    gimnasioPlata.superadoPor(julian)
    gimnasioMaestraAnil.superadoPor(julian)

    julian.criterioDeMaestria(callejero)

*/