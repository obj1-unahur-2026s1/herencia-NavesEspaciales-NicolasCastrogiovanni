class Nave {
    var velocidad = 0
    var direccion = 0
    var combustible = 0

    method acelerar(cuanto) {
        velocidad = (velocidad + cuanto).min(100000)
    }

    method desacelerar(cuanto) {
        velocidad = (velocidad + cuanto).max(0)
    }

    method irHaciaElSOl() {
        direccion = 10
    }

    method escaparSol() {
        direccion = -10
    }

    method ponerseEnParaleloSol() {
        direccion = 0
    }

    method acercarseUnPocoAlSol() {
        direccion = (direccion + 1).min(10)
    }

    method alejarseUnPocoAlSol() {
        direccion = (direccion - 1).max(-10)
    }

    method cargarCombustible(unValor) {
        combustible += unValor
    }

    method descargarCombustible(unValor) {
        combustible -= unValor
    }


    method prepararViaje() {
      self.cargarCombustible(30000)
      self.acelerar(5000)
    }

    method estaTranquila() {
      return
        (combustible >= 4000) && (velocidad <= 12000)
        && self.condicionAdicional()
    }

    method condicionAdicional() 


    method recibirAmenaza() {
        self.escapar()
        self.avisar()
    }

    method escapar() 
    method avisar() 

    method estaDeRelajo() {
        self.estaTranquila()
        self.tienePocaActividad()
    }

    method tienePocaActividad() {
        return true
    }
}

class NaveBaliza inherits Nave {
    var baliza
    var cambioDeColor = false

    method cambiarColorDeBaliza(colorNuevo) {
      baliza = colorNuevo
      cambioDeColor = true
    }

    override method tienePocaActividad() {
        return
            cambioDeColor
    }

    method baliza() {
      return baliza
    }
    
    override method prepararViaje() {
        super()
        self.cambiarColorDeBaliza("verde")
        self.ponerseEnParaleloSol()
    }

    override method condicionAdicional() {
        baliza != "rojo"
    }

    override method escapar() {
        self.irHaciaElSOl()
    }

    override method avisar() {
      
    }
}

class NaveDePasajeros inherits Nave {
    const pasajeros 
    var comida
    var bebida
    var cantidadDeComidaServida = 0

    method cargarComida(unValor) {
      comida = comida + unValor
    }

    method descargarComida(unValor) {
      comida = comida - unValor
      cantidadDeComidaServida += unValor
    }

    method cargarBebida(unValor) {
      bebida = bebida + unValor
    }

    method descargarBebida(unValor) {
      bebida = bebida - unValor
      cantidadDeComidaServida += unValor
    }

    override method tienePocaActividad() {
      return cantidadDeComidaServida < 50
    }

    override method prepararViaje() {
      super()
      self.cargarComida(4 * pasajeros)
      self.cargarBebida(6 * pasajeros)
      self.acercarseUnPocoAlSol()
    }

    override method condicionAdicional() {
      return true
    }

    method consumirComida(unValor) {
        comida -= unValor
    }

    method consumirBebida(unValor) {
        bebida -= unValor
    }

    override method escapar() {
        self.acelerar(velocidad)
    }

    override method avisar() {
        self.consumirComida(pasajeros) 
        self.consumirBebida(pasajeros * 2)
    }


}

class NaveDeCombate inherits Nave {
    var estaVisible = true
    var misilesDesplegados = false
    const mensaje = []
    method ponerseVisible() {
      estaVisible = true
    }

    method ponerseInvisible() {
      estaVisible = false
    }

    method desplegarMisiles() {
      misilesDesplegados = true
    }

    method replegarMisiles() {
      misilesDesplegados = false
    }

    method misilesDesplegados() {
      return misilesDesplegados
    }

    method emitirMensaje(unMensaje) {
      mensaje.add(unMensaje)
    }

    method mensajeEmitido() {
      return
            mensaje
    }

    method primerMensajeEmitido() {
      return
            mensaje.first()
    }

    method ultimoMensajeEmitido() {
      return
            mensaje.last()
    }

    method esEscueta() {
      !mensaje.any({m => m.length() > 30})
    }

    override method prepararViaje() {
        super()
        self.ponerseInvisible()
        self.replegarMisiles()
        self.acelerar(15000)
        self.emitirMensaje("Saliendo en mision")
    }

    override method condicionAdicional() {
      return
        !misilesDesplegados
    }

    override method escapar() {
      self.acercarseUnPocoAlSol()
      self.acercarseUnPocoAlSol()
    }

    override method avisar() {
      self.emitirMensaje("Amenaza recibida")
    }
}

class NaveHospital inherits NaveDePasajeros {
    var tienePreparadoQuirofano = false

    method prepararQuirofano() {
        tienePreparadoQuirofano = true
    }

    method desprepararQuirofano() {
        tienePreparadoQuirofano = false
    }

    method tieneLosQuirofanosPreparado() {
      return
        tienePreparadoQuirofano
    }

    override method condicionAdicional() {
      return
        !tienePreparadoQuirofano
    }

    override method recibirAmenaza() {
        super()
        self.prepararQuirofano()
    }
}

class NaveDeCombateSigilosa inherits NaveDeCombate {
    
    override method condicionAdicional() {
        return
        super() && estaVisible
    }

    override method escapar() {
      super()
      self.desplegarMisiles()
      self.ponerseInvisible()
    }

}






