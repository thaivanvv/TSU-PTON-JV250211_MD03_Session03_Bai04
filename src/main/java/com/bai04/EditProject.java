package com.bai04;

import com.bai04.Entity.Project;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "EditProject", value = "/EditProject")
public class EditProject extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        Project project = null;
        for(Project p : ProjectServlet.projects){
            if(p.getId()==id){
                project = p;
            }
        }
        request.setAttribute("project",project);
        request.getRequestDispatcher("layout/editProject.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String img = request.getParameter("img");

        for(Project p : ProjectServlet.projects){
            if(p.getId()==id){
                p.setName(name);
                p.setDescription(description);
                p.setImage(img);
            }
        }

        // reset Project list
        response.sendRedirect("/ProjectServlet");
    }
}