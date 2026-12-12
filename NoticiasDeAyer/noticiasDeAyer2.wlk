class Noticia{
    const fechaDePublicacion
    const periodista
    var gradoDeImportancia = 1
    const property titulo
    const palabrasClave = ["espectacular", "increíble", "grandioso"]
    const property desarrollo

    method gradoDeImportancia() = gradoDeImportancia
    method fechaDePublicacion() = fechaDePublicacion

// Punto 1
    method esCopada() = self.esImportante() && self.esReciente() && self.criterioDeNoticia()
    method esImportante() = self.gradoDeImportancia() >= 8
    method esReciente() {
        const hoy = new Date()
        return self.fechaDePublicacion() <= hoy && (hoy - self.fechaDePublicacion()) < 3 
        // La fecha de publicacion es menor al dia de hoy, y la diferencia de dias tiene que ser menor a 3 dias
    }
    method criterioDeNoticia()  // Anonimo para redefinir en cada herencia
// Fin Punto 1
// Punto 2
    method esSensacionalista() = self.tienePalabrasClave()
    method tienePalabrasClave() = palabrasClave.any({palabra => titulo.toLowerCase().contains(palabra)})
    
    method esChivo() = false
    
// Fin Punto 2
// Punto 3
    method estaBienEscrita(){
        if(!self.validarBuenaEscritura())
            self.error("La noticia no esta bien escrita")
    }
    method validarBuenaEscritura() = titulo.words().size() >= 2 && !self.desarrollo().isEmpty()
}

class Articulo inherits Noticia{
    const link = []

    method cantidadDeLinks() = link.size()
    method tieneMuchosLinks() = self.cantidadDeLinks() >= 2

    override method criterioDeNoticia() = self.tieneMuchosLinks()
}

class Chivo inherits Noticia{
    const producto
    var dineroRecaudado // Medido en Millones

    override method criterioDeNoticia() = dineroRecaudado > 2
    override method esChivo() = true
}

class Reportaje inherits Noticia{
    var entrevistado
    const reportadoSensacionalista = "Dibu Martínez"

    method tieneLetrasImpares() = entrevistado.size().odd()
    method tieneUnEntrevistadoPreferencial() = entrevistado == reportadoSensacionalista

    override method criterioDeNoticia() = self.tieneLetrasImpares()
    override method esSensacionalista() = super() && self.tieneUnEntrevistadoPreferencial()
}

class Cobertura inherits Noticia{
    const noticiasRelacionadas = #{}

    method todasNoticiasCopadas() = noticiasRelacionadas.forAll({noticia => noticia.esCopada()})

    override method criterioDeNoticia() = self.todasNoticiasCopadas()
}

class Periodista{
    const nombre
    const fechaDeIngreso
    const property preferencia
    const publicaciones = []
    
    method preferenciaDeNoticia(noticia) = preferencia.leGusta(noticia)
// Punto 3    
    method puedePublicar(noticia){
        if(self.validarNoticiasQueNoLeGustan(noticia))
            self.error("No puede publicar mas de dos noticias que no le gustan.")
    }
    method validarNoticiasQueNoLeGustan(noticia) = !self.preferenciaDeNoticia(noticia) && self.noLeGustanPorDia() >= 2

    method noLeGustanPorDia() = publicaciones.count({noticia => self.sePublicoHoy(noticia) && !self.preferenciaDeNoticia(noticia)})
    method sePublicoHoy(noticia) = noticia.fechaDePublicacion() == new Date()

    method publicar(noticia){
        self.puedePublicar(noticia)
        noticia.estaBienEscrita()
        publicaciones.add(noticia)
    }
// Fin Punto 3
// Punto 4
    method esNuevoYPublicoHacePoco() = self.ingresoHacePoco() && self.publicoEnLaUltimaSemana()
    method ingresoHacePoco(){
        const hoy = new Date()

        return fechaDeIngreso.plusYears(1) >= hoy 
    }
    method publicoEnLaUltimaSemana() = publicaciones.any({noticia => (new Date() - noticia.fechaDePublicacion()) <= 7})
}
// Son todas preferencias
object noticiaCopada{
    method leGusta(noticia) = noticia.esCopada()
}
object noticiaSensacionalista{
    method leGusta(noticia) = noticia.esSensacionalista()
}
object vago{
    method limiteDePalabras() = 100
    method leGusta(noticia) = noticia.esChivo() || self.desarrolloCorto(noticia)
    method desarrolloCorto(noticia) = noticia.desarrollo().words().size() < self.limiteDePalabras()
}
object joseDeZer{
    method leGusta(noticia) = noticia.titulo().startsWith(self.letra())
    method letra() = "T"
}

class Multimedio{
    const periodistas = #{}

    method publicaronHacePoco() = periodistas.filter({periodista => periodista.esNuevoYPublicoHacePoco()})
}