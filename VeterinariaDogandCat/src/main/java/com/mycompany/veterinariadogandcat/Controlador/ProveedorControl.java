
package com.mycompany.veterinariadogandcat.Controlador;

import com.mycompany.veterinariadogandcat.Modelo.Proveedor;
import com.mycompany.veterinariadogandcat.ModeloDAO.ProveedorDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class ProveedorControl extends HttpServlet {

    private final String LisPr= "Vista/Consultar.jsp";
    private final String NewPr= "Vista/NuevoProveedor.jsp";
    private final String ModPr="Vista/BuscarIdProveedor.jsp";
    
    private final ProveedorDAO prdao=new ProveedorDAO();
   
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String opcion=request.getParameter("opcion");
        
        switch(opcion){
            case "consultar":
                consultar(request, response);
                break;
            case "nuevoproveedor":
                nuevoproveedor(request, response);
                break;
            case "registrarproveedor":
                registroproveedor(request, response);
                break;
            case "buscar":
                buscarproveedor(request, response);
                break;
            case "modificarproveedor":
                modificarproveedor(request, response);
                break;
            default:
                throw new AssertionError();
        }
        
    }
    
    protected void consultar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        request.setAttribute("proveedor", prdao.mostrar());
        request.getRequestDispatcher(LisPr).forward(request, response) ;
    }
       
    private void nuevoproveedor(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException{
        
        request.setAttribute("proveedor", new Proveedor());
        request.getRequestDispatcher(NewPr).forward(request, response);
    }

    private void registroproveedor(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
        
        Proveedor pr =new Proveedor();
        pr.setId_proveedor(Integer.parseInt(request.getParameter("identificacion")));
        pr.setRazon_social(request.getParameter("razon_social"));
        pr.setDireccion(request.getParameter("direccion"));
        pr.setTelefono(request.getParameter("telefono"));
        pr.setCorreo(request.getParameter("correo"));
       
        /*cldao.NuevoProveedor(pr);*/
        int res;
        String idc=request.getParameter("idc");
        if (idc.equals("nuevo")){
            res=prdao.NuevoRegistroProveedor(pr);
        }
        else{
            res=prdao.ActualizarRegistroProveedor(pr);
        }
        if (res>0){
            response.sendRedirect("ProveedorControl?opcion=consultar");
        }
        else{
            request.setAttribute("proveedor", pr);
            request.getRequestDispatcher(NewPr).forward(request,response) ;
        }
    }
    
    private void buscarproveedor(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
        
        request.getRequestDispatcher(ModPr).forward(request, response);

    }
    
    private void modificarproveedor(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException{
              
        int id_proveedor=Integer.parseInt(request.getParameter("idbuscar"));               
        Proveedor pr = (Proveedor) prdao.BuscarIdProveedor(id_proveedor);
        
        if(pr!=null){
            request.setAttribute("proveedor", pr);
            request.getRequestDispatcher(NewPr).forward(request, response);        }
    }

    
     // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>


   

    
}



