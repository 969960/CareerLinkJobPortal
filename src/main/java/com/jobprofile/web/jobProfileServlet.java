package com.jobprofile.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.employee.dao.DBConnection;
import com.jobprofile.dao.JobProfileDAO;
import com.jobprofile.model.JobProfile;

@WebServlet({"/insert_JobProfile","/Edit_Jobprofile","/Delete_JobProfile","/viewJobProfiles","/listJob"})
public class jobProfileServlet extends HttpServlet {
    private JobProfileDAO dao;

    @Override
    public void init() { dao = new JobProfileDAO(); }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String path = request.getServletPath();

        switch (path) {

            case "/Edit_Jobprofile":
                showEditForm(request, response); break;
            case "/viewJobProfiles":
                listJobProfiles(request, response); break;
            case "/listJob":
                listJob(request, response); break;
            default:
                response.sendRedirect("Company_view_jobProfiles.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String path = request.getServletPath();

        switch (path) {
        	case "/insert_JobProfile": insertJobProfile(request, response); break;

            case "/Edit_Jobprofile": updateJobProfile(request, response); break;
            case "/Delete_JobProfile": deleteJobProfile(request, response); break;
        }
    }

    // Insert
    private void insertJobProfile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("CName") == null) {
                response.sendRedirect("Login.jsp");
                return;
            }

            String cname = (String) session.getAttribute("CName");

            JobProfile jp = new JobProfile();
            jp.setCName(cname);
            jp.setJobTitle(request.getParameter("jobTitle"));
            jp.setExperience(request.getParameter("experience"));
            jp.setSalary(request.getParameter("salary"));
            jp.setMinPercentage(request.getParameter("minPercentage"));
            jp.setYop(request.getParameter("yop"));
            jp.setNoOfVac(Integer.parseInt(request.getParameter("NoOfVac")));
            jp.setLastDate(java.sql.Date.valueOf(request.getParameter("LastDate")));
            jp.setCriteria(request.getParameter("criteria"));
            jp.setDescription(request.getParameter("description"));

            dao.insertJobProfile(jp);

            response.sendRedirect("Company_view_jobProfiles.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Error.jsp"); // optional error page
        }
    }


    // Edit GET
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("jobId"));
        JobProfile jp = dao.getJobProfileById(id);
        request.setAttribute("jobProfile", jp);
        RequestDispatcher rd = request.getRequestDispatcher("Company_Edit_jobProfiles.jsp");
        rd.forward(request, response);
    }

    // Update POST
    private void updateJobProfile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            JobProfile jp = new JobProfile();
            jp.setId(Integer.parseInt(request.getParameter("id")));
            jp.setCName(request.getParameter("CName"));
            jp.setJobTitle(request.getParameter("jobTitle"));
            jp.setExperience(request.getParameter("experience"));
            jp.setSalary(request.getParameter("salary"));
            jp.setMinPercentage(request.getParameter("minPercentage"));
            jp.setYop(request.getParameter("yop"));
            jp.setNoOfVac(Integer.parseInt(request.getParameter("NoOfVac")));
            jp.setLastDate(java.sql.Date.valueOf(request.getParameter("LastDate")));
            jp.setCriteria(request.getParameter("criteria"));
            jp.setDescription(request.getParameter("description"));

            dao.updateJobProfile(jp);
            response.sendRedirect("Company_view_jobProfiles.jsp");
        } catch (Exception e) { e.printStackTrace(); }
    }

    // Delete
    private void deleteJobProfile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("jobId"));
        dao.deleteJobProfile(id);
        response.sendRedirect(request.getHeader("Referer"));
    }

    // List jobs for company
    private void listJobProfiles(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("CompanyLogin.jsp"); return;
        }
        String cname = (String) session.getAttribute("companyName"); // assuming set at login
        List<JobProfile> jobs = dao.getJobProfilesByCompany(cname);
        request.setAttribute("jobList", jobs);
        RequestDispatcher rd = request.getRequestDispatcher("View_CompanyProfilesFOr_Employers.jsp");
        rd.forward(request, response);
    }

    // List jobs for admin
    private void listJob(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<JobProfile> jobs = dao.listAllJobs();
        request.setAttribute("jobList", jobs);
        RequestDispatcher rd = request.getRequestDispatcher("ManageJobs.jsp");
        rd.forward(request, response);
    }
}
