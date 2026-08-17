//Escribir aqui los objetos
object galvan {
 var sueldo = 15000
 var dinero = 0
 var deuda = 0
 var deudaAnterior = 0 
 
 method gastar(dineroAGastar) {
   dinero = dinero - dineroAGastar
   if (dinero < 0) {
     deuda = deuda - dinero
     dinero = 0
   }
 }

 method aumentoDelMes(aumento) {
  sueldo = sueldo + aumento
 }

 method sueldo() {
   return sueldo 
 }
 method deuda() {
   return deuda
 }
 method pagoDelMesPorGimenez(pago) {
   deuda = deuda - pago
   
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

 method pagoDelMesPorGimenez(pago) {
  pagoDelMes = pagoDelMes + pago
  empanadasVendidas = 0
 }

 method totalCobrado() {
   sueldo = self.sueldo() + pagoDelMes
 }
}

object gimenez {
    var fondo = 300000
   

method pagarEmpleado(empleado){
    fondo = fondo - empleado.sueldo()
    empleado.pagoDelMesPorGimenez(empleado.sueldo())
}

method fondo() {
    return fondo
} 

}