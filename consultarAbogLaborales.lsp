;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Recorre todos los consorcios y muestra únicamente los abogados
;; cuyo tipo sea LABORAL. Es una consulta especializada que no
;; modifica datos del sistema.
;; Corresponde a la opción 5 del menú.

;; ----------------------------------------------------------------
;; consultar-abogados-laborales
;; Recorre la lista completa de consorcios y sus abogados, filtrando
;; solo aquellos con tipo LABORAL. Imprime el consorcio al que 
;; pertenecen y los datos del abogado.
;; ----------------------------------------------------------------
(defun consultar-abogados-laborales ()
  (format t "Ingrese el NIT del consorcio: ")
  (setq nit-consorcio (read))

  (setq consorcio (buscar-consorcio nit-consorcio))

  (if (equal consorcio 0)
      (format t "Error: No existe consorcio con NIT ~a~%" nit-consorcio)

      (progn
        (setq contador 0)

        (dotimes (i (consorcio-contador-abogados consorcio))
          (let ((ab (aref (consorcio-abogados consorcio) i)))
            (when (equal (abogado-tipo ab) "LABORAL")
              (incf contador))))

        (format t "~%El consorcio con NIT ~a tiene ~a abogado(s) LABORALES.~%"
                nit-consorcio contador)
      )
  )
)
