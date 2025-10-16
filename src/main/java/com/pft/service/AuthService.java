package com.pft.service;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.UserDao;
import com.pft.dto.LoginRequestDTO;
import com.pft.dto.SignupRequestDTO;
import com.pft.model.User;

@Service
public class AuthService {

	private final UserDao userDao;

	@Autowired
	public AuthService(UserDao userDao) {
		this.userDao = userDao;
	}

	public User login(LoginRequestDTO loginRequest) {
		// Retrieve user by email
		User user = userDao.findByEmail(loginRequest.getEmail()).orElse(null);

		if (user != null && user.getPassword().equals(loginRequest.getPassword())) {
			return user; // Successful login
		}

		return null; // Invalid credentials
	}

	public User signup(SignupRequestDTO signupRequest) {
		// Create new user
		User user = new User();
		user.setEmail(signupRequest.getEmail());
		user.setPhone(signupRequest.getPhone());
		user.setPassword(signupRequest.getPassword()); // You can add hashing logic here later
		user.setName(signupRequest.getName());
		user.setRole("USER"); // Default role for new users
		user.setCreatedDate(new java.sql.Date(System.currentTimeMillis()));

		// Save new user to database
		return userDao.save(user);
	}

	public boolean isValidEmail(String email) {
		String emailRegex = "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
		Pattern pattern = Pattern.compile(emailRegex);
		Matcher matcher = pattern.matcher(email);
		return matcher.matches();
	}

	public boolean isValidPhoneNumber(String phone) {
		return phone != null && phone.matches("\\d{10}");
	}

	public boolean emailExists(String email) {
		return userDao.emailExists(email);
	}
}
