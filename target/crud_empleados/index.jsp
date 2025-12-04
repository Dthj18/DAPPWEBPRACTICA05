<%@ page import="java.util.*,dao.*,model.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>CRUD Empleados y Departamentos</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 40px;
            background-color: #f4f7f6;
            color: #333;
        }
        h2 {
            border-bottom: 2px solid #007bff;
            padding-bottom: 5px;
            color: #007bff;
            margin-top: 30px;
        }
        form {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            display: flex;
            gap: 15px;
            align-items: center;
        }
        input[type="text"], select {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            flex-grow: 1;
        }
        input[type="submit"] {
            background-color: #28a745;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #218838;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #fff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
            font-size: 0.9em;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        a {
            color: #dc3545;
            text-decoration: none;
            font-weight: bold;
        }
        a:hover {
            text-decoration: underline;
        }
        hr {
            border: 0;
            height: 1px;
            background-image: linear-gradient(to right, rgba(0, 0, 0, 0), #ccc, rgba(0, 0, 0, 0));
            margin: 40px 0;
        }
    </style>
</head>
<body>

<%
    // Inicialización de DAOs
    DepartamentoDAO ddao = new DepartamentoDAO();
    EmpleadoDAO edao = new EmpleadoDAO();

    // Variable para el departamento que se va a editar
    Departamento departamentoAEditar = null; 
    
    // Variable para el empleado que se va a editar (reutilizada del código anterior)
    Empleado empleadoAEditar = null; 

    // ----------------------------------------------------------------
    // 1. CAPTURA para Editar DEPARTAMENTO (Pre-carga el formulario)
    // ----------------------------------------------------------------
    if (request.getParameter("editDep") != null) {
        try {
            int id = Integer.parseInt(request.getParameter("editDep"));
            departamentoAEditar = ddao.getById(id);
        } catch (NumberFormatException ignored) {}
    }

    // ----------------------------------------------------------------
    // 2. PROCESAMIENTO de Guardar/Actualizar Departamento
    // ----------------------------------------------------------------
    if (request.getParameter("addDepartamento") != null || request.getParameter("updateDepartamento") != null) {
        
        String nombre = request.getParameter("nombreDepartamento");
        String idStr = request.getParameter("departamentoId"); // ID oculto para edición
        
        if (nombre != null && !nombre.trim().isEmpty()) {
            
            Departamento dAGuardar;
            
            // Si hay un ID, es una actualización
            if (idStr != null && !idStr.isEmpty()) {
                dAGuardar = ddao.getById(Integer.parseInt(idStr));
                if (dAGuardar == null) dAGuardar = new Departamento();
                dAGuardar.setId(Integer.parseInt(idStr));
            } else {
                // Si no hay ID, es una creación
                dAGuardar = new Departamento();
            }
            
            dAGuardar.setNombre(nombre);
            ddao.save(dAGuardar);
            
            // Aplicar PRG para evitar el reenvío
            response.sendRedirect("index.jsp"); 
            return;
        }
    }

    // ----------------------------------------------------------------
    // 3. PROCESAMIENTO de Eliminar Departamento
    // ----------------------------------------------------------------
    if (request.getParameter("deleteDep") != null) {
        try {
            int id = Integer.parseInt(request.getParameter("deleteDep"));
            ddao.delete(id);
        } catch (NumberFormatException ignored) {}
        
        response.sendRedirect("index.jsp"); 
        return;
    }
    
    // ----------------------------------------------------------------
    // 4. LÓGICA DE EMPLEADOS (Se mueve aquí para que no interfiera con el PRG de departamento)
    // ----------------------------------------------------------------
    
    // PROCESAMIENTO de Guardar/Actualizar Empleado (Reutilizado del código anterior)
    if (request.getParameter("addEmpleado") != null || request.getParameter("updateEmpleado") != null) {
        
        String idStr = request.getParameter("empleadoId");
        String nombre = request.getParameter("nombreEmpleado");
        String direccion = request.getParameter("direccionEmpleado");
        String telefono = request.getParameter("telefonoEmpleado");
        
        try {
            int depId = Integer.parseInt(request.getParameter("departamentoId"));
            Departamento dep = ddao.listAll().stream().filter(d -> d.getId() == depId).findFirst().orElse(null);
            
            if (nombre != null && dep != null && !nombre.trim().isEmpty()) {
                
                Empleado empleadoAGuardar;
                
                // Si existe un ID, estamos actualizando (se reutiliza la lógica de empleado)
                if (idStr != null && !idStr.isEmpty()) {
                    empleadoAGuardar = edao.getById(Integer.parseInt(idStr));
                    if (empleadoAGuardar == null) empleadoAGuardar = new Empleado();
                    empleadoAGuardar.setId(Integer.parseInt(idStr));
                } else {
                    empleadoAGuardar = new Empleado();
                }
                
                empleadoAGuardar.setNombre(nombre);
                empleadoAGuardar.setDireccion(direccion);
                empleadoAGuardar.setTelefono(telefono);
                empleadoAGuardar.setDepartamento(dep);
                
                edao.save(empleadoAGuardar);
            }
        } catch (NumberFormatException ignored) {}
        
        response.sendRedirect("index.jsp");
        return;
    }

    // PROCESAMIENTO de Eliminar Empleado
    if (request.getParameter("deleteEmp") != null) {
        try {
            int id = Integer.parseInt(request.getParameter("deleteEmp"));
            edao.delete(id);
        } catch (NumberFormatException ignored) {}
        
        response.sendRedirect("index.jsp");
        return;
    }
    
    // CAPTURA para Editar EMPLEADO (Debe ir después del procesamiento, antes del renderizado)
    if (request.getParameter("editEmp") != null) {
        try {
            int id = Integer.parseInt(request.getParameter("editEmp"));
            empleadoAEditar = edao.getById(id);
        } catch (NumberFormatException ignored) {}
    }
%>

<h2>Gestión de Departamentos (<%= departamentoAEditar != null ? "Modificar" : "Agregar" %>)</h2>
<form method="post">
    <% if (departamentoAEditar != null) { %>
        <input type="hidden" name="departamentoId" value="<%= departamentoAEditar.getId() %>"/>
    <% } %>
    
    <label for="depName">Nombre:</label> 
    <input type="text" id="depName" name="nombreDepartamento" required
           value="<%= departamentoAEditar != null ? departamentoAEditar.getNombre() : "" %>" />
           
    <input type="submit" name="<%= departamentoAEditar != null ? "updateDepartamento" : "addDepartamento" %>" 
           value="<%= departamentoAEditar != null ? "Guardar Cambios" : "Agregar Departamento" %>"/>
</form>

<table>
    <thead>
        <tr><th>ID</th><th>Nombre</th><th>Acción</th></tr>
    </thead>
    <tbody>
    <%
        for (Departamento d : ddao.listAll()) {
    %>
    <tr>
        <td><%= d.getId() %></td>
        <td><%= d.getNombre() %></td>
        <td>
            <a href="?editDep=<%=d.getId()%>">Modificar</a> |
            <a href="?deleteDep=<%=d.getId()%>">Eliminar</a>
        </td>
    </tr>
    <% } %>
    </tbody>
</table>

<hr>

<h2>Gestión de Empleados (<%= empleadoAEditar != null ? "Modificar" : "Agregar" %>)</h2>
<form method="post">
    <% if (empleadoAEditar != null) { %>
        <input type="hidden" name="empleadoId" value="<%= empleadoAEditar.getId() %>"/>
    <% } %>
    
    <label for="empName">Nombre:</label> 
    <input type="text" id="empName" name="nombreEmpleado" required
           value="<%= empleadoAEditar != null ? empleadoAEditar.getNombre() : "" %>"/>
    
    <label for="empDir">Dirección:</label> 
    <input type="text" id="empDir" name="direccionEmpleado"
           value="<%= empleadoAEditar != null ? empleadoAEditar.getDireccion() : "" %>"/>
    
    <label for="empTel">Teléfono:</label> 
    <input type="text" id="empTel" name="telefonoEmpleado"
           value="<%= empleadoAEditar != null ? empleadoAEditar.getTelefono() : "" %>"/>
    
    <label for="depSelect">Departamento:</label>
    <select name="departamentoId" id="depSelect">
        <%
            for (Departamento d : ddao.listAll()) {
                // Selecciona el departamento correcto si estamos editando un empleado
                boolean selected = (empleadoAEditar != null && empleadoAEditar.getDepartamento().getId() == d.getId());
        %>
            <option value="<%=d.getId()%>" <%= selected ? "selected" : "" %>><%=d.getNombre()%></option>
        <% } %>
    </select>
    
    <input type="submit" name="<%= empleadoAEditar != null ? "updateEmpleado" : "addEmpleado" %>" 
           value="<%= empleadoAEditar != null ? "Guardar Cambios" : "Agregar Empleado" %>"/>
</form>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Dirección</th>
            <th>Teléfono</th>
            <th>Departamento</th>
            <th>Acción</th>
        </tr>
    </thead>
    <tbody>
    <%
        for (Empleado e : edao.listAll()) {
    %>
    <tr>
        <td><%= e.getId() %></td>
        <td><%= e.getNombre() %></td>
        <td><%= e.getDireccion() %></td>
        <td><%= e.getTelefono() %></td>
        <td><%= e.getDepartamento().getNombre() %></td>
        <td>
            <a href="?editEmp=<%=e.getId()%>">Modificar</a> |
            <a href="?deleteEmp=<%=e.getId()%>">Eliminar</a>
        </td>
    </tr>
    <% } %>
    </tbody>
</table>

</body>
</html>