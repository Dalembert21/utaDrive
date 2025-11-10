<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Todos los Vehículos - UTA DRIVE</title>
    <link rel="stylesheet" href="../estilos/estilos.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
</head>

<body>
    <header class="site-header">
        <div class="logo">
            <a href="listadoVehiculos.php">UTA DRIVE</a>
        </div>
        <div class="hamburger" id="hamburger">
            <div></div>
            <div></div>
            <div></div>
        </div>
        <nav class="nav-menu">
            <ul>
                <li><a href="index.html">Inicio</a></li>
                <li><a href="listadoVehiculos.php">Vehículos</a></li>
                <li><a href="sobreNosotros.html">Sobre Nosotros</a></li>
                <li class="perfil-menu">
                    <a href="#" id="perfilLink">Perfil</a>
                    <ul class="submenu">
                        <li><a href="../vista/login.html" id="login">Iniciar Sesión</a></li>
                        <li><a href="misReservas.html" id="misReservas" style="display: none;">Mis Reservas</a></li>
                        <li><a href="#" id="logout" style="display: none;">Cerrar Sesión</a></li>
                    </ul>
                </li>
            </ul>
        </nav>
    </header>
    <div class="title-container">
        <h2>Vehículos disponibles en UTA DRIVE</h2>
    </div>
    <!-- Filtros -->
    <div class="filter-container">
        <div class="filter-item">
            <label for="tipoAuto">Tipo de Auto:</label>
            <select id="tipoAuto" data-tipo="tipoAuto" ></select>
        </div>
        <div class="filter-item">
            <label for="anio">Año:</label>
            <select id="anio" data-anio="anio"></select>
        </div>
        <div class="filter-item">
            <label for="transmision">Transmisión:</label>
            <select id="transmision" data-transmision="transmision"></select>
        </div>
        <div class="filter-item">
            <label for="combustible">Tipo de Combustible:</label>
            <select id="combustible" data-combustible="combustible"></select>
        </div>
        <button id="resetFilters" class="restablecerFiltros">Restablecer filtrado</button>
    </div>
    <div class="cards-container"></div>
<div class="modalAlqui" id="modalAlquiler" style="display:none;">
    <div class="modal-contentAl">
        <span class="close-btn">&times;</span>
        <h3 class="tituloAlquiler">Alquiler de Vehículos UTA DRIVE</h3>
        <form id="formReserva">
        <input type="hidden" id="matricula" name="matricula">
  
    <input type="hidden" id="impuesto" name="impuesto" value="1"> <!-- Impuesto fijo -->
    <input type="hidden" id="estadoReserva" name="estadoReserva" value="Pendiente">
        <label for="nombre">Nombre Completo:</label>
            <input type="text" id="nombre" name="nombre" required>
            <label for="cedula">Número de Identificación:</label>
            <input type="text" id="cedula" name="cedula" required>
            <label for="telefono">Celular:</label>
            <input type="number" id="telefono" name="telefono" required>
            <label for="correo">Correo Electrónico:</label>
            <input type="email" id="correo" name="correo" required>  
            <label for="fechaInicio">Fecha de inicio:</label>
<div class="fecha-hora-container">
    <input type="date" id="fechaInicio" name="fechaInicio" required min="">
</div>
<p class="mensaje-horario">La fecha de entrega se habilita si define una fecha de inicio</p>

<label for="fechaFin">Fecha de entrega:</label>
<div class="fecha-hora-container">
    <input type="date" id="fechaFin" name="fechaFin" required min="" disabled> <!-- Deshabilitado inicialmente -->
</div>
<label for="ubicacionRecogida">Ubicación de Recogida:</label>
<select id="ubicacionRecogida" name="ubicacionRecogida" required>
</select>
<label for="ubicacionDevolucion">Ubicación de Devolución:</label>
<select id="ubicacionDevolucion" name="ubicacionDevolucion" required>
</select>
            <div class="form-footer">
                <button type="submit" class="btn-confirmar">Confirmar Reserva</button>
                <button type="button" class="btn-cancelar" onclick="cerrarModal()">Cancelar</button>
            </div>
        </form>
    </div>
</div>
    <footer class="site-footer">
        <div class="footer-content">
            <p>&copy; 2024 UTA DRIVE. Todos los derechos reservados.</p>
        </div>
    </footer>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var nombreUsuario = localStorage.getItem('nombreUsuario');
            var loginLink = document.getElementById('login');
            var misReservasLink = document.getElementById('misReservas');
            var logoutLink = document.getElementById('logout');
            const formReserva = document.getElementById('formReserva');
            const fechaActual = new Date();
    const fechaUTC = new Date(fechaActual.getTime() - fechaActual.getTimezoneOffset() * 60000);
    const fechaFormateada = fechaUTC.toISOString().split('T')[0];

  
    const fechaInicioInput = document.getElementById('fechaInicio');
    const fechaFinalInput = document.getElementById('fechaFin');
    fechaInicioInput.setAttribute('min', fechaFormateada);
    fechaFinalInput.disabled = true;
    fechaInicioInput.addEventListener('change', function () {
        const fechaSeleccionada = fechaInicioInput.value;

if (fechaSeleccionada) {      
    fechaFinalInput.disabled = false;

    
    const fechaInicio = new Date(fechaSeleccionada);
    fechaInicio.setDate(fechaInicio.getDate() + 1); // Añadir un día a la fecha de inicio

    const fechaMinimaFin = fechaInicio.toISOString().split('T')[0];
    fechaFinalInput.setAttribute('min', fechaMinimaFin);

    
    if (fechaFinalInput.value < fechaMinimaFin) {
        fechaFinalInput.value = fechaMinimaFin;
    }
} else {
    fechaFinalInput.disabled = true;
    fechaFinalInput.value = '';
}
    });

if (nombreUsuario) {
                misReservasLink.style.display = 'inline';
                logoutLink.style.display = 'inline';
                loginLink.style.display = 'none';

                var perfilMenu = document.querySelector('.perfil-menu > a');
                perfilMenu.innerText = nombreUsuario;

                if (window.location.pathname === '/vista/login.html') {
            window.location.href = '/index.html'; // Redirigir a la página principal
        }
            } else {
        loginLink.style.display = 'inline';
        misReservasLink.style.display = 'none';
        logoutLink.style.display = 'none';
        
      
    }

      // Prevenir que el usuario regrese a la página de login
      if (window.history && window.history.pushState) {
        window.history.pushState(null, null, window.location.href);
        window.onpopstate = function () {
            window.history.pushState(null, null, window.location.href);
        };
    }


            cargarOpcionesCombobox('http://localhost/app-Alquiler-Autos/backend/apiRestCards.php', 'tipoAuto', 'obtenerTiposVehiculos', 'tipo_vehiculo');
            cargarOpcionesCombobox('http://localhost/app-Alquiler-Autos/backend/apiRestCards.php', 'anio', 'obtenerAniosVehiculos', 'año_vehiculo');
            cargarOpcionesCombobox('http://localhost/app-Alquiler-Autos/backend/apiRestCards.php', 'transmision', 'obtenerTransmisiones', 'tipo_transmision');
            cargarOpcionesCombobox('http://localhost/app-Alquiler-Autos/backend/apiRestCards.php', 'combustible', 'obtenerCombustibles', 'tipo_combustible');

            cargarUbicaciones('http://localhost/app-Alquiler-Autos/backend/apiAlquiler.php', 'ubicacionRecogida', 'obtenerLugar');
            cargarUbicaciones('http://localhost/app-Alquiler-Autos/backend/apiAlquiler.php', 'ubicacionDevolucion', 'obtenerLugar');

            cargarVehiculos();
          
            // Agregar eventos de cambio para los selectores de filtro
            document.getElementById('tipoAuto').addEventListener('change', filtrarVehiculos);
            document.getElementById('anio').addEventListener('change', filtrarVehiculos);
            document.getElementById('transmision').addEventListener('change', filtrarVehiculos);
            document.getElementById('combustible').addEventListener('change', filtrarVehiculos);

            document.getElementById('resetFilters').addEventListener('click', function () {
    document.getElementById('tipoAuto').value = '';
    document.getElementById('anio').value = '';
    document.getElementById('transmision').value = '';
    document.getElementById('combustible').value = '';

    filtrarVehiculos(); // Llamar nuevamente para mostrar todos los vehículos
});

        });
        formReserva.addEventListener('submit', function (event) {
    event.preventDefault(); 
      const idUsuario = localStorage.getItem('idUsuario');

    const id_impuesto = document.getElementById('impuesto').value;

    const matricula_vehiculo = document.getElementById('matricula').value;
    const nombre_reservante = document.getElementById('nombre').value;
    const cedula_reservante = document.getElementById('cedula').value;
    const telefono_reservante = document.getElementById('telefono').value;
    const correo_reservante = document.getElementById('correo').value;
    const fecha_inicio = document.getElementById('fechaInicio').value;
    const fecha_fin = document.getElementById('fechaFin').value;
    const id_ubicacion_recogida = document.getElementById('ubicacionRecogida').value;
    const id_ubicacion_entrega = document.getElementById('ubicacionDevolucion').value;   
    const estado_reserva = document.getElementById('estadoReserva').value;

    if (!nombre_reservante || !cedula_reservante || !telefono_reservante || !correo_reservante || !fecha_inicio || !fecha_fin || !id_ubicacion_recogida || !id_ubicacion_entrega) {
        alert("Por favor, completa todos los campos.");
        return;
    }   

      // Crear un objeto con los datos de la reserva
       const reservaData = {
        id_usuario: idUsuario,
        nombre_reservante: nombre_reservante,
        cedula_reservante: cedula_reservante,
        telefono_reservante: telefono_reservante,
        correo_reservante: correo_reservante,
        fecha_inicio: fecha_inicio,
        fecha_fin: fecha_fin,
        id_ubicacion_recogida: id_ubicacion_recogida,
        id_ubicacion_entrega: id_ubicacion_entrega,
        matricula_vehiculo: matricula_vehiculo,
        id_impuesto: id_impuesto,
        estado_reserva: estado_reserva
    };
    
  
    fetch('http://localhost/app-Alquiler-Autos/backend/alquiler.php', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json'
    },
    body: JSON.stringify(reservaData)
})
.then(response => {
    console.log(response); 
    return response.json();
})
.then(data => {
    console.log('Datos recibidos:', data);  // Verifica qué datos llegan
    if (data.id_reserva) {
        alert('Reserva realizada con éxito!');
        window.location.href = `detallesReserva.html?idReserva=${data.id_reserva}`;
    } else {
        alert('No se recibió un ID de reserva');
    }
})

.catch(error => {
    console.error('Error al realizar la reserva:', error);
    alert('Error al realizar la reserva');
});

});
     

function abrirModal(event) {
    // Prevenir cualquier acción predeterminada del botón
    event.preventDefault();

    // Verificar si el usuario está logueado
    var nombreUsuario = localStorage.getItem('nombreUsuario');
    
    if (!nombreUsuario) {
        // Si no está logueado, mostrar un mensaje
        alert("Debe iniciar sesión para realizar una reserva.");
        // Redirigir al login (opcional)
        window.location.href = "../vista/login.html"; // Redirige a la página de login
        return; // Detener la ejecución para que no se abra el modal
    }
    document.querySelectorAll('.reservar-btn').forEach(function (btn) {
    btn.addEventListener('click', function () {
        // Obtener el precio de la tarjeta asociada
        const card = this.closest('.card'); // Encontrar la tarjeta más cercana

        // Abrir el modal de reserva (si es necesario)
        document.getElementById('modalAlquiler').style.display = 'block';
    });
});

  // Mostrar el modal si el usuario está logueado
  const modal = document.getElementById('modalAlquiler');
    modal.style.display = 'flex';

    var matricula = $(event.target).data('id');  // Asumiendo que el 'data-id' contiene la matrícula
    document.getElementById('matricula').value = matricula; 

    // Agregar funcionalidad para cerrar el modal
    const closeBtn = modal.querySelector('.close-btn');
    closeBtn.addEventListener('click', cerrarModal);

    // Si se hace clic fuera del contenido del modal, se cierra
    modal.addEventListener('click', function (e) {
        if (e.target === modal) {
            cerrarModal();
        }
    });
}

function cerrarModal() {
    const modal = document.getElementById('modalAlquiler');
    modal.style.display = 'none';
}
function cargarUbicaciones(apiUrl, comboboxId, action) {
        $.ajax({
            url: `${apiUrl}?action=${action}`,
            method: 'GET',
            dataType: 'json',
            success: function (data) {
                const combobox = document.getElementById(comboboxId);
                combobox.innerHTML = '<option value="">Seleccionar ubicación</option>';
                data.forEach(item => {
                    const option = document.createElement('option');
                    option.value = item.id_ubicacion;  // Cambia 'lugar' por el campo que devuelve la API
                    option.textContent = item.nombre_ubicacion;  // Cambia 'lugar' si es necesario
                    combobox.appendChild(option);
                });
            },
            error: function (error) {
                console.error(`Error al cargar ubicaciones desde ${apiUrl}:`, error);
            }
        });
    }
   
    function cargarVehiculos() {
    $.ajax({
        url: 'http://localhost/app-Alquiler-Autos/backend/apiRestCards.php',
        method: 'GET',
        data: { action: 'obtenerVehiculos' },
        dataType: 'json',
        success: function (vehiculos) {
            const cardsContainer = document.querySelector('.cards-container');
            cardsContainer.innerHTML = '';

            vehiculos.forEach(vehiculo => {
                console.log(vehiculo);
                const card = document.createElement('div');
                card.classList.add('card');
                card.setAttribute('data-id', vehiculo.matricula_vehiculo);
                card.setAttribute('data-tipo', vehiculo.tipo_vehiculo);
                card.setAttribute('data-anio', vehiculo.año_vehiculo);
                card.setAttribute('data-transmision', vehiculo.tipo_transmision);
                card.setAttribute('data-combustible', vehiculo.tipo_combustible);
                card.innerHTML = `
                    <img src="../fotosVehiculos/${vehiculo.imagen_vehiculo}"  
                         onerror="this.onerror=null; this.src='../fotosVehiculos/default.jpg'">
                    <h2>${vehiculo.marca_vehiculo} ${vehiculo.modelo_vehiculo}</h2>
                    <p>Marca: ${vehiculo.marca_vehiculo} | Modelo: ${vehiculo.modelo_vehiculo}</p>
                    <p>Año: ${vehiculo.año_vehiculo} | Color: ${vehiculo.color_vehiculo}</p>
                    <p>Transmisión: ${vehiculo.tipo_transmision} | Combustible: ${vehiculo.tipo_combustible}</p>
                    <p class="precio">Precio: $${vehiculo.precio_vehiculo} /día</p>
                    <div class="card-footer">
                        <button class="btn-reservar" data-id="${vehiculo.matricula_vehiculo}">Reservar</button>
                    </div>
                `;

                cardsContainer.appendChild(card);
            });

            const reservarButtons = document.querySelectorAll('.btn-reservar');
            reservarButtons.forEach(button => {
                button.addEventListener('click', abrirModal);
            });
        },
        error: function (error) {
            console.error("Error al obtener vehículos:", error);
        }
    });
}

function filtrarVehiculos() {
    const tipoAuto = document.getElementById('tipoAuto').value;
    const anio = document.getElementById('anio').value;
    const transmision = document.getElementById('transmision').value;
    const combustible = document.getElementById('combustible').value;
    
    const cardsContainer = document.querySelector('.cards-container');
    const cards = cardsContainer.querySelectorAll('.card');
    cards.forEach(card => {
        const matchesTipo = !tipoAuto || card.getAttribute('data-tipo') === tipoAuto;
        const matchesAnio = !anio || card.getAttribute('data-anio') === anio;
        const matchesTransmision = !transmision || card.getAttribute('data-transmision') === transmision;
        const matchesCombustible = !combustible || card.getAttribute('data-combustible') === combustible;

        if (matchesTipo && matchesAnio && matchesTransmision && matchesCombustible) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
}


        function cargarOpcionesCombobox(apiUrl, comboboxId, action, field) {
            $.ajax({
                url: `${apiUrl}?action=${action}`,
                method: 'GET',
                dataType: 'json',
                success: function (data) {
                    const combobox = document.getElementById(comboboxId);
                    combobox.innerHTML = '<option value="">Todos</option>';
                    data.forEach(item => {
                        const option = document.createElement('option');
                        option.value = item[field];
                        option.textContent = item[field];
                        combobox.appendChild(option);
                    });

                    //console.log(`Opciones cargadas para ${comboboxId}:`, data);
                },
                error: function (error) {
                    console.error(`Error al cargar ${comboboxId}:`, error);
                }
            });
        }

        document.getElementById('logout').addEventListener('click', function () {
            localStorage.removeItem('nombreUsuario');
            localStorage.removeItem('idUsuario');
            window.location.replace('index.html');
        });

    

    </script>
</body>

</html>
