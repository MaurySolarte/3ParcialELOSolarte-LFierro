;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Este archivo cumple con:
;;   - Definir estructuras usadas por toda la aplicación.
;;   - Crear vectores globales donde se almacenarán los consorcios.
;;   - Configurar el contador global para saber cuántos consorcios se han
;;     registrado.
;;------------------------------------------------------------------------------

;; Definición de la estructura ABOGADO
(defstruct abogado
  tarjeta-profesional
  nombre
  tipo
)

;; Definición de la estructura CONSORCIO
(defstruct consorcio
  (abogados (make-array 2 :initial-element 0))
  nit
  nombre
  modalidad
  (contador-abogados 0)
)

;; Contador global para saber cuántos consorcios se han registrado
(defparameter *contador* 0)

;; Vector global que contendrá exactamente DOS consorcios
(defparameter *consorcios* (make-array 2 :initial-element 0))

