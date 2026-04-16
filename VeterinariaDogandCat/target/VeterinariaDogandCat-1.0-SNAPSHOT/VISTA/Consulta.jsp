
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <title>Clientes</title>
    </head>
    <body>
        <%@ include file="/Vista/Menu.jsp"%>
        <div class="container mt-3">
            <div class="card">
                <div class="card-body">
                    <h3 align="center">Lista de Clientes</h3>
                    <hr />
                    <a href="ClienteControl?opcion=nuevocliente" class="btn btn-success btn-sm"><i class="fa fa-plus-square"></i>Nuevo Registro</a>
                    <table class="table table-bordered table-striped mt-2">
                        <head>
                        <tr>
                            <th>Id</th>
                            <th>Nombre</th>
                            <th>Apellido</th>
                            <th>Direccion</th>
                            <th>Telefono</th>
                            <th>Correo</th>
                            <th>Nombre_mascota</th>
                            <th>Domicilio</th>
                        </tr>
                        </head>
                        <body>
                            <c:forEach items="${clientes}" var="item">
                            <tr>
                                <td>${item.id_cliente}</td>
                                <td>${item.nombre}</td>
                                <td>${item.apellido}</td>
                                <td>${item.direccion}</td>
                                <td>${item.telefono}</td>
                                <td>${item.correo}</td>
                                <td>${item.nombre_mascota}</td>
                                <td>${item.domicilio}</td>
                            </tr>
                        </c:forEach>
                        </body>
                    </table>
                </div>

            </div>
        </div>
    </body>
</html>
