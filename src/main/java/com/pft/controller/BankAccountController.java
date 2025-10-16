package com.pft.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.pft.model.BankAccount;
import com.pft.model.User;
import com.pft.service.BankAccountService;

import jakarta.servlet.http.HttpSession;

@Controller // Marks this class as a Spring MVC Controller
public class BankAccountController {

	@Autowired // Injects BankAccountService dependency
	private BankAccountService bankAccountService;

	@GetMapping("/bankAccounts") // Displays list of user's bank accounts
	public String viewAccounts(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Get current user from session
		List<BankAccount> accounts = bankAccountService.getAccountsByUserId(user.getId()); // Fetch user's accounts
		model.addAttribute("accounts", accounts); // Add accounts to model
		return "bank/bankAccounts"; // Return view to display accounts
	}

	@GetMapping("/add") // Loads the add account page
	public String addAccount() {
		return "bank/bankAccounts"; // Placeholder - reuses bankAccounts view
	}

	@PostMapping("/addAccount") // Handles form submission to add a new account
	public String addAccountToDB(@ModelAttribute BankAccount account, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Get current user from session
		account.setAccUsrId(user.getId()); // Set user ID on the new account
		bankAccountService.addBankAccount(account); // Add account to database
		return "redirect:/bankAccounts"; // Redirect to account list
	}

	@PostMapping("/updateAccount") // Handles account update form submission
	public String updateAccount(@ModelAttribute BankAccount account) {
		bankAccountService.updateBankAccount(account); // Update account in database
		return "redirect:/bankAccounts"; // Redirect to account list
	}

	@GetMapping("/deleteAccount") // Handles account deletion request
	public String deleteAccount(@RequestParam("accId") int accId) {
		bankAccountService.deleteBankAccount(accId); // Delete account by ID
		return "redirect:/bankAccounts"; // Redirect to account list
	}

	@GetMapping("/transfer") // Loads the fund transfer page
	public String showTransferPage(Model model) {
		model.addAttribute("accounts", bankAccountService.getAllAccounts()); // Add all accounts to model
		return "bank/transfer"; // Return transfer view
	}

	@PostMapping("/transfer") // Handles transfer request
	public String transferFunds(@RequestParam("fromAccountId") int fromAccountId,
			@RequestParam("toAccountId") int toAccountId, @RequestParam("amount") double amount, Model model) {

		boolean success = bankAccountService.transferFunds(fromAccountId, toAccountId, amount); // Perform transfer
		String message = success ? "Transfer successful!" : "Transfer failed. Insufficient funds."; // Set message

		// Fetch account names for display
		List<BankAccount> accounts = bankAccountService.getAllAccounts();
		String fromAccountName = "";
		String toAccountName = "";

		for (BankAccount account : accounts) {
			if (account.getAccId() == fromAccountId) {
				fromAccountName = account.getAccName(); // Get from account name
			}
			if (account.getAccId() == toAccountId) {
				toAccountName = account.getAccName(); // Get to account name
			}
		}

		// Add transfer result and data to the model
		model.addAttribute("message", message);
		model.addAttribute("fromAccountName", fromAccountName);
		model.addAttribute("toAccountName", toAccountName);
		model.addAttribute("amount", amount);
		model.addAttribute("accounts", accounts);

		return "bank/transfer"; // Reload transfer page with status
	}
}
