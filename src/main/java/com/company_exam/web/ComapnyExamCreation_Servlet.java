package com.company_exam.web;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.company_exam.dao.ComapnyExamCreation_dao;
import com.company_exam.model.Exam;
import com.employee.dao.DBConnection;

@WebServlet({"/InsertExamCreation", "/deleteExam", "/viewExams", "/updateExam"})

public class ComapnyExamCreation_Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ComapnyExamCreation_dao dao;

    @Override
    public void init() {
        dao = new ComapnyExamCreation_dao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();
        HttpSession session = request.getSession();

        switch(action) {
            case "/viewExams":
                // Step 1: Get username from session
                String username = (String) session.getAttribute("username");
                if (username == null) {
                    response.sendRedirect("Login.jsp");
                    return;
                }

                // Step 2: Get companyName from DB via DAO
                String companyName = dao.getCompanyNameByUsername(username);

                // ✅ Step 3: Get exams from DAO
                List<Exam> exams = dao.getExamsByCompany(companyName);

                // ✅ Step 4: Set exams in request attribute
                request.setAttribute("Exams", exams);

                // ✅ Step 5: Forward to JSP
                request.getRequestDispatcher("Company_examview.jsp").forward(request, response);
                break;

            case "/deleteExam":
                String post = request.getParameter("Post");
                dao.deleteExam(post);
                // Redirect to /viewExams so the list is refreshed
                response.sendRedirect("viewExams");
                break;

            default:
                response.sendRedirect("Company_Home_Page.jsp");
        
           
        }
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String action = request.getServletPath();

        HttpSession session = request.getSession();
        String companyId = (String) session.getAttribute("CName");


        if (companyId == null) {
            response.sendRedirect("Company_Home_Page.jsp");
            return;
        }

        try {
            switch(action) {

                case "/InsertExamCreation":
                    Exam e = new Exam();
                    e.setJobID(request.getParameter("JobID"));  // ✔️ Correct company ID
                    e.setPost(request.getParameter("Post"));
                    e.setExamID(request.getParameter("ExamID"));
                    e.setExamName(request.getParameter("ExamName"));
                    e.setCutoff(request.getParameter("Cutoff"));


                    dao.insertExam(e);
                    response.sendRedirect("viewExams");
                    break;

                case "/updateExam":
                    Exam ue = new Exam();
                    ue.setJobID(request.getParameter("JobID"));
                    ue.setPost(request.getParameter("Post"));
                    ue.setExamID(request.getParameter("ExamID"));
                    ue.setExamName(request.getParameter("ExamName"));
                    ue.setCutoff(request.getParameter("Cutoff"));

                    dao.updateExam(ue);
                    response.sendRedirect("viewExams");
                    break;

                default:
                    response.sendRedirect("Company_Home_Page.jsp");
            }
        } catch(Exception ex) {
            ex.printStackTrace();
        }
    }
}
