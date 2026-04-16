<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
 <head>
          <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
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
            }
            body {
                text-align: center;
                }

            .formulario button:hover {
  background: #0056b3;
}
form{
    background:rgb(EFC7C7);
    margin: auto;
    border: 1px solid white;
    padding: 20px;
    width: 50%;
    box-sizing: border-box;
    box-shadow: 2px 2px 8px 8px black;
}
     body {
  position: relative; /* Padre de referencia */
}

.logo-esquina {
  position: absolute;
  top: 300px;
  right: 15px;
  width: 300px;
  height: auto;
}
                      
                
                
                
                
            </style>
    <body>
 <%@ include file="Menu.jsp"%>
       <img src="../IMAGENES/DOG AN CAT LOGO FINAL.png" alt="Logo" class="logo-esquina"/>
        
   <div class="container mt-3">
            <div class="card">
                <div class="card-body">>
                <a class="navbar-brand" href="index.jsp"><i class="fas fa-home"></i>INICIO</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>  
                
                <div class="dropdown">
                    <a class="btn btn-secondary dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false"> <h2 class="mb-0">CLIENTE</h2></a>
              <ul class="dropdown-menu">
                  <li class="nav-item dropdown">
          <ul class="dropdown-menu" aria-labelledby="dropInicio">
             <li><a class="dropdown-item" href="ClienteControl?opcion=consultar">CONSULTAR</a></li>
               <li><a class="dropdown-item" href="ClienteControl?opcion=buscar">ACTUALIZAR</a></li>
                <li><a class="dropdown-item" href="ClienteControl?opcion=eliminar">ELIMINAR</a></li>
                 </ul>
                </div>
                  <div class="row justify-content-center">
    <!-- Formulario de Registro (Centrado) -->
<div class="container mt-5 mb-5">
            <div class="row">
                <div class="col">
                    <form method="POST" action="clienteControl">
                        <input type="hidden" name="opcion" value="actualizar" />
                        <div class="card shadow h-100">
                            <div class="card-header bg-primary text-white">
                                <h4 class="mb-0">INFORMACION DEL CLIENTE</h4>
                            </div>
            <div class="card-body">
                <form action="Controlador?menu=Cliente" method="POST">
                    <div class="mb-3">
                        <label class="form-label">ID_CLIENTE</label>
                        <input type="text" name="txtId" class="form-control">
                    </div>
                    <div class="mb-3 mt-3">
                        <label class="form-label">NOMBRE</label>
                        <input type="text" name="txtNombre" class="form-control">
                    </div>
                    <div class="mb-3 mt-3">
                        <label class="form-label">APELLIDO</label>
                        <input type="text" name="txtApellido" class="form-control">
                    </div>
                    <div class="mb-3 mt-3">
                        <label class="form-label">DIRECCION</label>
                        <input type="text" name="txtDireccion" class="form-control">
                    </div>  
                    <div class="mb-3 mt-3">
                        <label class="form-label">TELEFONO</label>
                        <input type="text" name="txtTelefono" class="form-control">
                    </div> <!-- Cierre de div faltante -->
                    <div class="mb-3 mt-3">
                        <label class="form-label">CORREO</label>
                        <input type="text" name="txtCorreo" class="form-control">
                    </div>
                    <!-- Agregué un botón de ejemplo para que tenga sentido el formulario -->
                    <button type="submit" class="btn btn-primary w-100">Guardar</button>
                </form>
            </div>
        </div>
    </div>
</div>
                        
           <script src="https://jsdelivr.net"></script>
    </body>                                
</html>