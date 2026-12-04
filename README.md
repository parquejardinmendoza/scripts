# scripts

Scripts para las computadoras del Parque Jardín Mendoza.

## Pantallas del anunciador

Las computadoras Debian (MATE, LightDM) de las salas velatorias muestran la pantalla de su sala del anunciador de Odoo
(`https://odoo.parquejardinmendoza.com/anunciador/<número de sala>`) en Firefox en modo kiosco, con el usuario
`monitor` iniciando sesión solo. Como se conectan por wifi, Firefox espera a que la página responda (hasta unos 5
minutos) antes de abrirse.

En cada computadora, con la sesión de `monitor` y sin `sudo`, se copia `linux/parque-auto-browser.sh` (el repo es
privado: con un pendrive, o con `nano parque-auto-browser.sh` y pegando el contenido) y se corre con el número de
sala, que está en Parque > Anunciador > Enlaces:

```bash
sh parque-auto-browser.sh 1
sudo reboot
```

Para deshacerlo, `linux/parque-undo-auto-browser.sh`.
