package com.pft.controller;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.pft.model.Lending;
import com.pft.model.LendingReceivedPayment;
import com.pft.model.User;
import com.pft.service.LendingService;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/lending")
public class LendingController {

	@Autowired
	private LendingService lendingService;

	@Autowired
	private UserService userService; // Assuming you have this

	// Display all lendings
	@GetMapping("/lendings")
	public String showLendings(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		List<Lending> lendings = lendingService.getLendingsByUserId(userId);

		model.addAttribute("user", user);
		model.addAttribute("lendings", lendings);
		return "lend/lendings";
	}

	// Show lending details + past payments
	@GetMapping("/viewPayments")
	public String lendingDetails(@RequestParam("lendingId") int lendingId, @RequestParam("userId") int userId,
			Model model) {
		Lending lending = lendingService.getLendingById(lendingId);
		List<LendingReceivedPayment> payments = lendingService.getPaymentsByLendingId(lendingId);
		model.addAttribute("lending", lending);
		model.addAttribute("payments", payments);
		model.addAttribute("userId", userId);
		return "lend/lendingDetails";
	}

	@PostMapping("/deletePayment")
	public String deletePayment(@RequestParam("paymentId") int paymentId, @RequestParam("lendingId") int lendingId,
			@RequestParam("userId") int userId) {

		lendingService.deleteLendingPayment(paymentId); // Call service to delete the payment

		return "redirect:viewPayments?lendingId=" + lendingId + "&userId=" + userId;

	}

	// Add a new lending
	@PostMapping("/addLending")
	public String addLendig(@RequestParam("userId") int userId, Model m) {
		User user = userService.findById(userId).get();
		m.addAttribute("user", user);
		return "lend/addLending";
	}

	@PostMapping("/saveLending")
	public String saveLending(@Validated Lending lending, Model m) {
		System.out.println(lending.toString());

		lendingService.saveLending(lending);
		return "redirect:lendings";
	}

	// Add a new payment
	@PostMapping("/addLendingPayment")
	public String addPayment(@RequestParam("lending_id") int lending_id,
			@RequestParam("payment_date") Date payment_date, @RequestParam("amount_received") double amount_received,
			@RequestParam("userId") int userId) {
		LendingReceivedPayment payment = new LendingReceivedPayment();
		payment.setLending_id(lending_id);
		payment.setAmount_received(amount_received);
		payment.setPayment_date(payment_date);

		lendingService.savePayment(payment);
		return "redirect:viewPayments?lendingId=" + payment.getLending_id() + "&userId=" + userId;

	}

	// Delete a loan
	@PostMapping("/deleteLending")
	public String deleteLending(@RequestParam("lendingId") int lendingId) {

		lendingService.deleteLending(lendingId);
		return "redirect:lendings";
	}

	@PostMapping("/updateLending")
	public String updateLendig(@RequestParam("lendingId") int lendingId, @Validated Lending lending) {
		lendingService.updateLending(lendingId, lending);
		return "redirect:lendings";
	}

	@PostMapping("/editLending")
	public String editLending(@RequestParam("lendingId") int lendingId, @RequestParam("userId") int userId, Model m) {
		Lending lending = lendingService.getLendingById(lendingId);
		User user = userService.findById(userId).get();
		m.addAttribute("lending", lending);
		m.addAttribute("user", user);
		return "lend/editLending";
	}
}
