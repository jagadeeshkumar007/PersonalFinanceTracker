package com.pft.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;

import com.pft.dto.LoginRequestDTO;
import com.pft.dto.SignupRequestDTO;
import com.pft.model.User;
import com.pft.service.AuthService;

import jakarta.servlet.http.HttpSession;

@Controller // Indicates this class is a Spring MVC controller
@SessionAttributes("user") // Store the entire User object in the session
public class AuthController {

	private final AuthService authService;

	@Autowired // Injects AuthService through constructor
	public AuthController(AuthService authService) {
		this.authService = authService;
	}

	// GET Request for Root Page, redirect to login
	@GetMapping("/")
	public String redirectToLogin() {
		return "redirect:/login"; // Redirect to login page
	}

	// GET Request for Login Page
	@GetMapping("/login")
	public String loginPage() {
		return "auth/login"; // Return login view
	}

	// POST Request for Login
	@PostMapping("/login")
	public String login(@ModelAttribute LoginRequestDTO request, Model model, HttpSession session) {
		// Authenticate user
		User user = authService.login(request);
		if (user != null) {
			// Store the entire User object in the session
			session.setAttribute("user", user);
			System.out.print(user.getId()); // Print user ID for debugging

			// Redirect to dashboard if login is successful
			return "redirect:/dashboard";
		} else {
			// Show error message if login failed
			model.addAttribute("error", "Invalid credentials. Please try again.");
			return "auth/login"; // Reload login view with error
		}
	}

	// GET Request for Logout
	@GetMapping("/logout")
	public String logout(HttpSession session, SessionStatus status) {
		status.setComplete(); // Clear @SessionAttributes
		session.invalidate(); // Clear HttpSession
		return "redirect:/login";
	}

	// GET Request for Signup Page
	@GetMapping("/signup")
	public String signupPage() {
		return "auth/signup"; // Return signup view
	}

	// POST Request for Signup
	@PostMapping("/signup")
	public String signup(@ModelAttribute SignupRequestDTO request, Model model) {
		// Validate Email
		if (!authService.isValidEmail(request.getEmail())) {
			model.addAttribute("error", "Invalid email format.");
			return "auth/signup"; // Reload signup view with error
		}

		// Validate Phone Number
		if (!authService.isValidPhoneNumber(request.getPhone())) {
			model.addAttribute("error", "Invalid phone number format.");
			return "auth/signup"; // Reload signup view with error
		}

		// Check if email is already taken
		if (authService.emailExists(request.getEmail())) {
			model.addAttribute("error", "Email already exists.");
			return "auth/signup"; // Reload signup view with error
		}

		// Proceed with signup if no errors
		User user = authService.signup(request);
		if (user != null) {
			// Redirect to login page after successful signup
			return "redirect:/login";
		} else {
			model.addAttribute("error", "Signup failed. Please try again.");
			return "auth/signup"; // Reload signup view with error
		}
	}
}
