package com.pft.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.pft.model.BankAccount;
import com.pft.model.Loan;
import com.pft.model.LoanPayment;
import com.pft.model.User;
import com.pft.service.BankAccountService;
import com.pft.service.LoanService;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class LoanController {

	@Autowired
	private LoanService loanService;

	@Autowired
	private UserService userService;

	@Autowired
	private BankAccountService bankAccountService;

	// Display all loans
	@GetMapping("/loans")
	public String showLoans(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		List<Loan> loans = loanService.getLoansByUserId(userId);

		model.addAttribute("user", user);
		model.addAttribute("loans", loans);
		return "loans/loans";
	}

	// Show loan details + past payments
	@GetMapping("/viewPayments")
	public String loanDetails(@RequestParam("loanId") int loanId, @RequestParam("userId") int userId, Model model) {
		Loan loan = loanService.getLoanById(loanId);
		List<LoanPayment> payments = loanService.getPaymentsByLoanId(loanId);
		model.addAttribute("loan", loan);
		model.addAttribute("payments", payments);
		model.addAttribute("userId", userId);
		return "loans/loanDetails";
	}

	// Add a new loan
	@PostMapping("/addLoan")
	public String addLoan(@RequestParam("userId") int userId, HttpSession httpSession, Model model) {
		User user = (User) httpSession.getAttribute("user");
		List<BankAccount> bankAccounts = bankAccountService.getAccountsByUserId(user.getId());
		model.addAttribute("user", user);
		model.addAttribute("bankAccounts", bankAccounts);
		return "loans/addLoan";
	}

	@PostMapping("/saveLoan")
	public String saveLoand(@Validated Loan loan) {
		loanService.saveLoan(loan);
		return "redirect:loans";
	}

	// Add a new payment
	@PostMapping("/addLoanPayment")
	public String addPayment(@Validated LoanPayment payment, @RequestParam("userId") int userId) {
		loanService.savePayment(payment);
		return "redirect:viewPayments?loanId=" + payment.getLoan_id() + "&userId=" + userId;
	}

	// Delete a loan
	@PostMapping("/deleteLoan")
	public String deleteLoan(@RequestParam("loanId") int loanId) {
		loanService.deleteLoan(loanId);
		return "redirect:loans";
	}

	@PostMapping("/updateLoan")
	public String updateLoan(@RequestParam("loanId") int loanId, @Validated Loan loan) {
		loanService.updateLoan(loanId, loan);
		return "redirect:loans";
	}

	@PostMapping("/editLoan")
	public String editLoan(@RequestParam("loanId") int loanId, @RequestParam("userId") int userId, Model m) {
		Loan loan = loanService.getLoanById(loanId);
		User user = userService.findById(userId).get();
		m.addAttribute("loan", loan);
		m.addAttribute("user", user);
		return "loans/editLoan";
	}

	@PostMapping("/deletePayment")
	public String deletePayment(@RequestParam("paymentId") int paymentId, @RequestParam("loanId") int loanId,
			@RequestParam("userId") int userId) {
		// Delete the payment
		loanService.deletePayment(paymentId);

		// Redirect to the loan details page after deletion
		return "redirect:viewPayments?loanId=" + loanId + "&userId=" + userId;
	}
}
