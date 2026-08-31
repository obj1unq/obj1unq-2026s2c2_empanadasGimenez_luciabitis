//Escribir aqui los objetos
object galvan {
 var sueldo = 15000
 var dinero = 0
 var deuda = 0
 
 method gastar(dineroAGastar) {
   dinero = dinero - dineroAGastar
   if (dinero < 0) {
     deuda = deuda - dinero
     dinero = 0
   }
 }
 
 method dinero() {
    return dinero 
 }
 method aumentoDelMes(aumento) {
  sueldo = sueldo + aumento
 }
 
 method sueldo(pago){
  sueldo = pago
 }

 method sueldo() {
   return sueldo 
 }
 method deuda() {
   return deuda
 }
 method cobrar() {
   dinero = dinero + sueldo
   
   deuda = deuda - sueldo
   if (deuda < 0) {
     dinero = dinero - deuda 
     deuda = 0               
   }
 }

}

object baigorria {
 var sueldo = 0
 var empanadasVendidas = 0
 var pagoDelMes = 0 

 method empanadasVendidas() {
  return empanadasVendidas
 }

 method vender(cantidad) {
  empanadasVendidas = empanadasVendidas + cantidad
  sueldo = sueldo + cantidad * 15
 }

 method sueldo() {
    return sueldo
 }

 method cobrar() {
  pagoDelMes = pagoDelMes + sueldo
  empanadasVendidas = 0
 }

 method totalCobrado() {
   sueldo = self.sueldo() + pagoDelMes
 }
}

object gimenez {
    var fondo = 300000
   

method pagarEmpleado(empleado){
    self.validarPago(empleado)
    fondo = fondo - empleado.sueldo()
    empleado.cobrar()
}

method fondo() {
    return fondo
} 

method validarPago(empleado) {
    if (fondo < empleado.sueldo()){
    self.error("no hay fondos suficientes" )
    }
}  

}