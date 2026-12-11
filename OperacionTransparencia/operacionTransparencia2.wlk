class Causa{
    const caratula
    var montoBase
    const property juecesDeCausa = #{}

    
    method perjuicioEconomico() = self.montoBase() + self.montoExtra()
    method montoExtra()
    method montoBase() = montoBase

    method tieneJuecesAmigos(juecesAmigos) = juecesAmigos.any({amigo => juecesDeCausa.contains(amigo)})
    method esTrambolika() = self.perjuicioEconomico() > 5
    method aumentarMontoBase(monto){
        montoBase += monto
    }


}

class Soborno inherits Causa{
    var hayArrepentidos

    method hayArrepentidos() = hayArrepentidos

    override method montoExtra() = if(self.hayArrepentidos()) 1 else 2

}

class ObraPublica inherits Causa(montoBase = 3){
    
    method cantidadDeJueces() = self.juecesDeCausa().size()
    method hayPocosJueces() = self.cantidadDeJueces() <= 2

    override method montoExtra() = if(self.hayPocosJueces()) 2 else 0
}

class CausaCompleja inherits Causa{
    const subCausas = []

    method subCausas() = subCausas
    method sumatoriaDeSubcausas() = self.subCausas().sum({causa => causa.montoExtra()})
 
    override method montoExtra() = self.sumatoriaDeSubcausas()
}

class Funcionario{
    const property nombre
    const causas = []
    var property patrimonio
    var property puesto
    const propuestas = []

//    method causas() = causas
    method comerseCausa(causa){
        self.tienePatrimonio()
        puesto.criterioDeAplicacion(self, causa)
        causas.add(causa)
    }
    method tienePatrimonio(){
        if(self.patrimonio() <= 0)
            self.error("No puede comerse una causa porque no tiene un mango.")
    }
    method teDejaPegado() = causas.filter({causa => causa.esTrambolika()})
    method saleEnMedios(){
        causas.forEach({causa => causa.aumentarMontoBase(0.1)})
    }
    method aceptarPropuesta(propuesta){
        if(!puesto.aceptaTalCual(propuesta))
            propuesta.extenderFecha()
        propuestas.add(propuesta)
    }

}

class PoderEjecutivo{
    const juecesAmigos = #{}
    const palabrasClave = ["aumento", "impuestos", "inflación"]

    method tieneJuecesAmigos(causa) = causa.tieneJuecesAmigos(juecesAmigos)
//    method palabrasClave() = palabrasClave

    method criterioDeAplicacion(funcnionario, causa){
        if(!self.tieneJuecesAmigos(causa))
            self.error("No tiene jueces amigos en la causa.")
    }

    method aceptaTalCual(propuesta) = palabrasClave.any({palabra => propuesta.descripcion().toLowerCase().contains(palabra)})


}

class Ministro{
    method tienePatrimonioParaLaCausa(funcionario, causa) = funcionario.patrimonio() > causa.perjuicioEconomico()/2

    method criterioDeAplicacion(funcionario, causa){
        if(!self.tienePatrimonioParaLaCausa(funcionario, causa))
            self.error("Su patrimonio es menor al 50% del perjuicio de la causa.")
    }

    method aceptaTalCual(propuesta) = propuesta.esCorta()
}

class Propuesta{
    const property descripcion
    const fechaDePresentacion
    var fechaDeCumplimiento

    method extenderFecha() { 
        fechaDeCumplimiento = fechaDeCumplimiento.plusYears(4)
    }
    method esCorta() = fechaDePresentacion.plusYears(1) > fechaDeCumplimiento
}