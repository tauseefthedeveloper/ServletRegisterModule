package user;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig
public class RegisterExample extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		processRequest(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		processRequest(req, resp);
	}
	protected void processRequest(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException{
		PrintWriter pw=resp.getWriter();		
		//getting all the information from form
		String name=req.getParameter("user_name");
		String password=req.getParameter("user_password");
		String email=req.getParameter("user_email");
		Part part=req.getPart("user_image");
		String filename=part.getSubmittedFileName();
		System.out.println(filename);
		try {
			Thread.sleep(3000);
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url="jdbc:mysql://localhost:3306/servletexamples";
			Connection con=DriverManager.getConnection(url,"root","tauseef@123");
			String q="insert into user (name,password,email,image) values (?,?,?,?)";
			PreparedStatement pt=con.prepareStatement(q);
			pt.setString(1, name);
			pt.setString(2, password);
			pt.setString(3, email);
			pt.setString(4, filename);
			pt.executeUpdate();
			//file upload
			InputStream is=part.getInputStream();
			byte[] image_data=new byte[is.available()];
			is.read(image_data);
			String path=req.getRealPath("/")+"img"+File.separator+filename;
			System.out.println(path);
			FileOutputStream fos=new FileOutputStream(path);
			fos.write(image_data);
			fos.close();
			is.close();
			pw.print("done");
			con.close();
		} catch (Exception e) {
			pw.println("<h1>"+e+"</h1>");
		}
	}
}
