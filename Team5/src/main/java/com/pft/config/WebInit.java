package com.pft.config;

import org.springframework.web.WebApplicationInitializer;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;
import org.springframework.web.servlet.DispatcherServlet;

import com.pft.filter.SessionCheckFilter;

import jakarta.servlet.FilterRegistration;
import jakarta.servlet.MultipartConfigElement;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRegistration;

public class WebInit implements WebApplicationInitializer {

	public WebInit() {
		// TODO Auto-generated constructor stub
	}

	static {
		System.out.println("running...");
	}

	@Override
	public void onStartup(ServletContext servletContext) throws ServletException {
		AnnotationConfigWebApplicationContext context = new AnnotationConfigWebApplicationContext();
		context.register(AppConfig.class);

		DispatcherServlet ds = new DispatcherServlet(context);
		ServletRegistration.Dynamic regis = servletContext.addServlet("dispatcher", ds);
		regis.setLoadOnStartup(1);
		regis.addMapping("/");

		regis.setMultipartConfig(new MultipartConfigElement("D:/temp/uploads", 10485760, 10485760, 0));

		FilterRegistration.Dynamic sessionFilter = servletContext.addFilter("sessionCheckFilter",
				new SessionCheckFilter());
		sessionFilter.addMappingForUrlPatterns(null, false, "/*");
	}

}
