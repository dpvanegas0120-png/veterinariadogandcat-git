<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />        
        <title>JSP Page</title>
    </head>
    <body>
        <%@ include file="Menu.jsp"%>
        <!-- Contenedor principal centrado -->
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card shadow">
                        <div class="card-header bg-primary text-white">
                            <h5 class="card-title mb-0">Buscar Cliente</h5>
                        </div>
                        <div class="card-body">
                            <!-- Formulario de busqueda -->
                            <form action="ClienteControl" method="GET">
                                <div class="input-group">
                                    
                                    <input type="text" class="form-control" name="idbuscar"  
                                           placeholder="Ingrese el c?digo o identificaci?n del cliente" 
                                           required aria-label="C?digo de cliente"
                                           aria-describedby="btnBuscar">
                                    <input type="hidden" name="opcion" value="modificarcliente">
                                    <button class="btn btn-primary btn-sm">
                                        <i class="bi bi-search"></i> Buscar
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>


    </div>
    
</body>
</html>
