package com.pft.controller;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.pft.model.User;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

	@Autowired
	private UserService userService;

	@GetMapping("/profile")
	public String showProfile(HttpServletRequest request, Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		Integer userId = user.getId();
		if (userId == null)
			return "redirect:/login";

		Optional<User> userOpt = userService.findById(userId);
		if (userOpt.isPresent()) {
			request.setAttribute("user", userOpt.get());
			return "profile";
		}

		return "profile";
	}

	@PostMapping("/updateProfile")
	public String updateProfile(HttpServletRequest request, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		Integer userId = user.getId();
		if (userId == null)
			return "redirect:/login";

		User newUser = new User();
		newUser.setId(userId);
		newUser.setName(request.getParameter("name"));
		newUser.setEmail(request.getParameter("email"));
		newUser.setPassword(request.getParameter("password"));
		newUser.setPhone(request.getParameter("phone"));

		userService.updateProfile(newUser);

		return "redirect:/user/profile";
	}

}
