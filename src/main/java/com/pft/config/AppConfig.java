package com.pft.config;

import java.io.InputStream;
import java.util.List;

import javax.sql.DataSource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.EnableAspectJAutoProxy;
import org.springframework.context.annotation.PropertySource;
import org.springframework.core.env.Environment;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.http.converter.json.MappingJackson2HttpMessageConverter;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.web.multipart.MultipartResolver;
import org.springframework.web.multipart.support.StandardServletMultipartResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.pft.util.MessagesDTO;

import jakarta.servlet.MultipartConfigElement;

@Configuration
@ComponentScan("com")
@EnableWebMvc
@EnableAspectJAutoProxy
@PropertySource("classpath:database.properties")
public class AppConfig implements WebMvcConfigurer {

	@Autowired
	Environment environment;

	@Bean
	public InternalResourceViewResolver jspViewResolver() {
		InternalResourceViewResolver resolver = new InternalResourceViewResolver();
		resolver.setPrefix("/WEB-INF/views/");
		resolver.setSuffix(".jsp");
		return resolver;
	}

	@Bean
	public DataSource dataSource() {
		DriverManagerDataSource dmds = new DriverManagerDataSource();
		dmds.setUrl(environment.getProperty("url"));
		dmds.setUsername(environment.getProperty("dbuser"));
		dmds.setPassword(environment.getProperty("dbpassword"));
		dmds.setDriverClassName(environment.getProperty("driver"));
		return dmds;
	}

	@Bean
	public JdbcTemplate jdbcTemplate(DataSource dataSource) {
		return new JdbcTemplate(dataSource);
	}

	@Override
	public void configureMessageConverters(List<HttpMessageConverter<?>> converters) {
		MappingJackson2HttpMessageConverter jconverter = new MappingJackson2HttpMessageConverter();
		ObjectMapper objm = new ObjectMapper();
		objm.findAndRegisterModules();
		jconverter.setObjectMapper(objm);
		converters.add(jconverter);
	}

	@Bean
	public LogConfig logbackConfig() {
		return new LogConfig();
	}

	@Override
	public void addResourceHandlers(ResourceHandlerRegistry registry) {
		// Add mappings for static resources
		registry.addResourceHandler("/js/**").addResourceLocations("/WEB-INF/js/");
		registry.addResourceHandler("/images/**").addResourceLocations("/images/");
	}

	@Bean(name = "multipartResolver")
	public MultipartResolver multipartResolver() {
		return new StandardServletMultipartResolver();

	}

	@Bean
	public MultipartConfigElement multipartConfigElement() {
		return new MultipartConfigElement("C:/temp/uploads", 10485760, 10485760, 0);
	}

	@Bean
	public MessagesDTO messagesDTO() throws Exception {
		ObjectMapper objectMapper = new ObjectMapper();
		InputStream inputStream = getClass().getClassLoader().getResourceAsStream("message.json");
		return objectMapper.readValue(inputStream, MessagesDTO.class);
	}
}
