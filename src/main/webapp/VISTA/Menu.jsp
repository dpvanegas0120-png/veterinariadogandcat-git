<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>VETERINARIA DOG AND CAT</title>
    <header>
       <H4>"Porque lo mereces y lo merecen, siempre al servicio y cuidado de tu mascota, encontrando bienestar y salud."</H4>  
    </header>
       <meta name="viewport" content="width=device-width, initial-scale=1">
            <link rel="stylesheet" href="https://www.w3schools.com/w3css/5/w3.css">
        <link rel="stylesheet" type="text/css" href="CSS/stilos.css">
        <style type="text/css">
             
            .boton{
                background-color: #ffcccc;
                color: black;
                border: none;
                padding: 10px;
                cursor: pointer;
           }
            .links{
                background-color: #f9f9f9;
                width: 148px;
                display:none;
                position: absolute;
                z-index: 1;
            }
            .links a{
                text-decoration: none;
                color: black;
                display: block;
                padding: 13px;
            }
            .links a:hover{
                background-color: #f1f1f1;
            }
            .dropdown:hover .links{
                display:block;
            }
            .navbar ul{
                margin: 0;
                padding: 0;
                display :flex;
                flex-direction: row;
              }
              .navbar li:hover {
                blackground-color:#f1f1f1;
                }
               .navbar li a {
                 display: block;
                 padding: 20px;
                 color: black;
                 font-size:16px;
                }
               .navbar-brand´{
                display: flex;
                justify-content: center;
                align-content: center;
                }   
                img {
                display: block;
                margin: auto;
                }  
               .navbar li a:hover {
                blackground-color:#f9f9f9;
                }
              
            .dropdown{
                position: relative;
                display: inline-block;
            }
            table, th, td{
                border: 1px solid black;
                border-collapse: collapse;
                padding: 10px;
            }
            h1 {
                font-family: "Serif";
            }
            h1 {
                background: #f7f5f5;
                font-weight: bold;
                padding: 15px;
                border-top:2px solid #ff0080;
                border-bottom:2px solid #ff0080;
                ;
            }
            body {
                background-color: rgb(96, 202, 238);

          

@media (min-width: 992px) {
    .navbar-nav .nav-item.dropdown:hover .dropdown-menu {
        display: block;
        margin-top: 0; /* Evita que se cierre al mover el mouse al menú */
        opacity: 1;
        visibility: visible;
        transition: all 0.3s ease;
    }
    
    .dropdown-menu {
        display: block;
        opacity: 0;
        visibility: hidden;
        transition: all 0.3s ease;
    }

    body {
  position: relative; /* Padre de referencia */
}

.logo-esquina {
  position: absolute;
  top: 400px;
  right: 15px;
  width: 300px;
  height: auto;
}
            </style>
    </head>
    <body>  
       <img src="../IMAGENES/DOG AN CAT LOGO FINAL.png" alt="Logo" class="logo-esquina"/>
        <br>
        <h1>VETERINARIA DOG AND CAT</h1>
        <hr />
         </li>
     <nav class="navbar navbar-expand-lg navbar-light bg-light">
  <div class="container-fluid">
    <!-- Botón para móviles -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
        
        <!-- INICIO -->
        <li class="nav-item dropdown">
          <ul class="dropdown-menu" aria-labelledby="dropInicio">
            <li><a class="dropdown-item" href="inicio.jsp"><h3>INICIO</h3></a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" href="registro cliente.jsp">Registrarse</a></li>
          </ul>
        </li>

        <!-- CLIENTE -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropCliente" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            <h3>CLIENTE</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropCliente">
            <li><a class="dropdown-item" href="Cliente.jsp">Cliente</a></li>
            <li><a class="dropdown-item" href="BuscarIdcliente.jsp">Buscar cliente</a></li>
          </ul>
        </li>

        <!-- PROVEEDOR -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropProveedor" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            <h3>PROVEEDOR</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropProveedor">
            <li><a class="dropdown-item" href="Proveedor.jsp">Proveedor</a></li>
            <li><a class="dropdown-item" href="BuscarIdproveedor.jsp">Buscar proveedor</a></li>
          </ul>
        </li>

        <!-- CITAS -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropCitas" role="button" data-bs-toggle="dropdown" aria-expanded="false">
           <h3>CITAS</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropCitas">
            <li><a class="dropdown-item" href="Consutorio.jsp">Consulta Veterinaria</a></li>
          </ul>
        </li>

        <!-- SERVICIOS -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropServicios" role="button" data-bs-toggle="dropdown" aria-expanded="false">
           <h3>SERVICIOS</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropServicios">
            <li><a class="dropdown-item" href="Baño y peluqueria.jsp">Baño y Peluquería</a></li>
            <li><a class="dropdown-item" href="Domicilio.jsp">Domicilio</a></li>
          </ul>
        </li>
 <!-- INVENTARIOS -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropInventarios" role="button" data-bs-toggle="dropdown" aria-expanded="false">
          <h3>INVENTARIOS</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropInventarios">
            <li><a class="dropdown-item" href="Alimentos.jsp">Alimentos</a></li>
            <li><a class="dropdown-item" href="Accesorios.jsp">Accesorios</a></li>
            <li><a class="dropdown-item" href="Medicamentos.jsp">Medicamentos</a></li> 
          </ul>
        </li>
<!-- COMPRAS -->
        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" id="dropCompras" role="button" data-bs-toggle="dropdown" aria-expanded="false">
           <h3>COMPRAS</h3>
          </a>
          <ul class="dropdown-menu" aria-labelledby="dropCompras">
            <li><a class="dropdown-item" href="Alimentos.jsp">Alimentos</a></li>
            <li><a class="dropdown-item" href="Accesorios.jsp">Accesorios</a></li>
            <li><a class="dropdown-item" href="Medicamentos.jsp">Medicamentos</a></li> 
          </ul>
        </li>        
 <li class="nav-item">
        <a class="nav-link" href="cerrar sesion.jsp"><h3>CERRAR SESION</h3></a>
      </li>          
      </ul>
    </div>
  </div>
</nav>
</html> 
    