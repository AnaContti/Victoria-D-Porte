object victoria{
    var edad = 25
    var altura = 165
    var disciplina = tenis
    var elemento = raqueta
    var entrenadores = 3

    method edad()=edad
    method cumplirAños(){
        edad += 1
    }
    method altura()=altura
    method actualizarAltura(unaAltura){
        altura = unaAltura
    }
    method disciplina()=disciplina
    method actualizarDisciplina(unaDisciplina){
        disciplina = unaDisciplina
        elemento = unaDisciplina.elemento()
    }
    method actualizarEntrenadores(cantidad){
        entrenadores = cantidad
    }
    

    method presupuestoTotal(){
        return entrenadores * comiteOlimpico.valor() + elemento.costo(self) + disciplina.presupuesto()
    }
}

object tenis{
    const elemento = raqueta
    var property hincha = 5
    method elemento() = elemento
    method presupuesto(){
        return 200 + (hincha * 3)
    } 
}

object judo{
    const elemento = trajeJudo
    var property medallas = 3
    method elemento() = elemento 
    method presupuesto(){
        return 160 * medallas
    } 
}

object hockey{
    const elemento = stick 
    method elemento() = elemento
    method presupuesto(){
        return 300 
    } 
}

object comiteOlimpico{
    var valor = 100
    method valor() = valor
    method actualizarValor( unValor){
        valor = unValor
    }
}

object raqueta{
    method costo(atleta){
        return (100 * atleta.edad()).min(3000)
    }
}

object trajeJudo{
    method costo(atleta){
        return 50 * atleta.altura()
    }
}

object stick{
    method costo(atleta){
        return 60 
    }
}