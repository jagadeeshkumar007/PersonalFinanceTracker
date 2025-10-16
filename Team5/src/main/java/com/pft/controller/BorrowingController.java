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

import com.pft.model.Borrowing;
import com.pft.model.BorrowingPayment;
import com.pft.model.User;
import com.pft.service.BorrowingService;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller // Marks this class as a Spring MVC controller
@RequestMapping("/borrow") // Maps all methods to URLs starting with /borrow
public class BorrowingController {

	private BorrowingService borrowingService;

	@Autowired // Injects UserService dependency
	private UserService userService;

	// Constructor injection for BorrowingService
	public BorrowingController(BorrowingService borrowingService) {
		this.borrowingService = borrowingService;
	}

	// Show all borrowings for the logged-in user
	@GetMapping
	public String showBorrowings(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Get user from session
		List<Borrowing> borrowings = borrowingService.getBorrowingsByUserId(user.getId()); // Fetch borrowings
		model.addAttribute("user", user);
		model.addAttribute("borrowings", borrowings);
		return "borrow/borrows"; // Return borrowings view
	}

	// View details of a specific borrowing
	@GetMapping("/viewBorrowingDetails")
	public String viewBorrowingDetails(@RequestParam("borrowingId") int borrowingId, Model model) {
		Borrowing borrowing = borrowingService.getBorrowingById(borrowingId); // Get borrowing by ID
		List<BorrowingPayment> borrowingPayments = borrowingService.getAllPayments(borrowingId); // Get related payments
		model.addAttribute("borrowing", borrowing);
		model.addAttribute("borrowingPayments", borrowingPayments);
		return "borrow/borrowDetails"; // Return details view
	}

	// Show form to create a new borrowing
	@PostMapping("/createBorrowing")
	public String createBorrowing(@RequestParam("userId") int userId, Model model) {
		User user = userService.findById(userId).get(); // Fetch user by ID
		model.addAttribute("user", user);
		return "borrow/addBorrowing"; // Show add borrowing form
	}

	// Save new borrowing to database
	@PostMapping("/saveBorrowing")
	public String saveBorrowing(@Validated Borrowing borrowing) {
		borrowingService.saveBorrowing(borrowing); // Save borrowing
		return "redirect:/borrow"; // Redirect to borrow list
	}

	// Show form to edit an existing borrowing
	@PostMapping("/editBorrowing")
	public String editBorrowing(@RequestParam("borrowingId") int borrowingId, @RequestParam("userId") int userId,
			Model model) {
		Borrowing borrowing = borrowingService.getBorrowingById(borrowingId); // Get borrowing to edit
		User user = userService.findById(userId).get(); // Fetch user
		model.addAttribute("borrowing", borrowing);
		model.addAttribute("user", user);
		return "borrow/editBorrowing"; // Show edit form
	}

	// Update existing borrowing with new data
	@PostMapping("/updateBorrowing")
	public String updateBorrowing(@RequestParam("borrowing_id") int borrowingId, @Validated Borrowing borrowing) {
		borrowingService.updateBorrowing(borrowingId, borrowing); // Update borrowing
		return "redirect:/borrow"; // Redirect to borrow list
	}

	// Delete a borrowing record
	@PostMapping("/deleteBorrowing")
	public String deleteBorrowing(@RequestParam("borrowingId") int borrowingId) {
		borrowingService.deleteBorrowing(borrowingId); // Delete borrowing by ID
		return "redirect:/borrow"; // Redirect to borrow list
	}

	// Delete a payment entry related to a borrowing
	@PostMapping("/deleteBorrowingPayment")
	public String deleteBorrowingPayment(@RequestParam("borrowpaymentId") int borrowpaymentId,
			@RequestParam("borrowingId") int borrowingId, @RequestParam("userId") int userId) {
		borrowingService.deleteBorrowingPayment(borrowpaymentId); // Delete payment by ID
		return "redirect:/borrow/viewBorrowingDetails?borrowingId=" + borrowingId + "&userId=" + userId; // Redirect
																											// back to
																											// details
																											// page
	}

	// Add a new payment for a borrowing
	@PostMapping("/addBorrowingPayment")
	public String addBorrowingPayment(@RequestParam("borrowing_id") int borrowingId, @RequestParam("usr_id") int userId,
			@RequestParam("payment_date") Date paymentDate, @RequestParam("amount_paid") double amountPaid,
			@RequestParam("lender_name") String lenderName) {

		BorrowingPayment payment = new BorrowingPayment(); // Create new payment
		payment.setBorrowing_id(borrowingId); // Set borrowing ID
		payment.setPayment_date(paymentDate); // Set payment date
		payment.setAmount_paid(amountPaid); // Set amount

		borrowingService.savePayment(payment); // Save payment

		return "redirect:/borrow"; // Redirect to borrow list
	}
}
