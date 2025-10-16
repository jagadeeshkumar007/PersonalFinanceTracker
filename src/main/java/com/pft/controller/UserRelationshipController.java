package com.pft.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.pft.model.User;
import com.pft.model.UserRelationship;
import com.pft.service.UserRelationshipService;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/relationships")
public class UserRelationshipController {

	@Autowired
	private UserRelationshipService userRelationshipService;
	@Autowired
	private UserService userService;

	@GetMapping
	public String showDashboard(HttpSession session, HttpServletRequest request) {
		User user = (User) session.getAttribute("user");
		int userId = user.getId();
		List<UserRelationship> pending = userRelationshipService.getPendingRequests(userId);
		List<UserRelationship> accepted = userRelationshipService.getAcceptedRelationships(userId);

		request.setAttribute("pendingRequests", pending);
		request.setAttribute("acceptedRelationships", accepted);

		return "relationships";
	}

	@PostMapping("/send")
	public String sendRelationship(HttpSession session, HttpServletRequest request,
			@RequestParam("relatedUserId") int relatedUserId,
			@RequestParam("relationshipType") String relationshipType) {
		User user = (User) session.getAttribute("user");
		int userId = user.getId();
		UserRelationship r = new UserRelationship();
		User relatedUser = userService.findById(relatedUserId).get();
		if (relatedUser == null) {
			request.setAttribute("errorMessage", "User does not exist.");
			return "relationships"; // Forward with error
		}
		if (userId == relatedUserId) {
			request.setAttribute("errorMessage", "User Id doesn't match with yours.");
			return "relationships"; // Forward with error
		}

		r.setUserId(userId);
		r.setRelatedUserId(relatedUserId);
		r.setRelationshipType(relationshipType);
		userRelationshipService.sendRequest(r);
		return "redirect:/relationships";
	}

	@PostMapping("/accept")
	public String acceptRequest(@RequestParam("id") int id) {
		userRelationshipService.acceptRequest(id);
		return "redirect:/relationships";
	}

	@PostMapping("/reject")
	public String rejectRequest(@RequestParam("id") int id) {
		userRelationshipService.rejectRequest(id);
		return "redirect:/relationships";
	}

	@PostMapping("/edit")
	public String editRelationship(@RequestParam("id") int id,
			@RequestParam("relationshipType") String relationshipType) {
		userRelationshipService.updateRelationshipType(id, relationshipType);
		return "redirect:/relationships";
	}
}