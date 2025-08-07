package com.bai04;

import com.bai04.Entity.Project;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "ProjectServlet", value = "/ProjectServlet")
public class ProjectServlet extends HttpServlet {
    public static final List<Project> projects = new ArrayList<>();

    public void init() throws ServletException {
        projects.add(new Project(1,"5-storey villa","Beautiful, It have good view of the appropriate.","https://cdn.houseviet.vn/images_project/6/6441/biet-thu-5-tang-hien-dai.jpg"));
        projects.add(new Project(2,"5m golf course","Fully airy, suitable for entertainment.","https://golfcity.com.vn/wp-content/uploads/2021/10/san-tap-golf-mini-trong-nha-cho-gia-dinh-4.jpg"));
        projects.add(new Project(3,"mini plane","Do not occupy easy -going and neat area","https://media-cdn-v2.laodong.vn/Storage/NewsPortal/2022/3/16/1022842/Maybay1.jpg"));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String active = request.getParameter("active");
        if(active != null && active.equals("del")){
            int id = Integer.parseInt(request.getParameter("id"));
            for(Project p:projects){
                if(p.getId()==id){
                    projects.remove(p);
                    break;
                }
            }
        }
        request.setAttribute("projects", projects);
        request.getRequestDispatcher("layout/projectList.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}