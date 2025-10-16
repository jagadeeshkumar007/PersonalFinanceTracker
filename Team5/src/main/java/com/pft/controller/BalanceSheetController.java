package com.pft.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.pft.model.BalanceSheet;
import com.pft.model.User;
import com.pft.service.AssetService;
import com.pft.service.BankAccountService;
import com.pft.service.BorrowingService;
import com.pft.service.InvestmentService;
import com.pft.service.LendingService;
import com.pft.service.LoanService;

import jakarta.servlet.http.HttpSession;

@Controller // Marks this class as a Spring MVC Controller
public class BalanceSheetController {

	@Autowired // Injects BankAccountService dependency
	private BankAccountService bankAccountService;

	@Autowired // Injects LoanService dependency
	private LoanService loanService;

	@Autowired // Injects BorrowingService dependency
	private BorrowingService borrowingService;

	@Autowired // Injects LendingService dependency
	private LendingService lendingService;

	@Autowired // Injects AssetService dependency
	private AssetService assetService;

	@Autowired // Injects InvestmentService dependency
	private InvestmentService investmentService;

	@GetMapping("/BalanceSheet") // Maps GET request to /BalanceSheet
	public String showBalanceSheet(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user"); // Get current user from session
		BalanceSheet sheet = new BalanceSheet(); // Create new BalanceSheet object

		// Set account balances and total balance
		sheet.setAccountBalances(bankAccountService.getAccountNamesAndBalances(user.getId()));
		sheet.setTotalBalance(bankAccountService.getTotalBalance(user.getId()));

		// Set loan details and total loan amount
		sheet.setBankLoans(loanService.getBankNameAndLoans(user.getId()));
		sheet.setTotalLoans(loanService.getTotalLoanAmountByUserId(user.getId()));

		// Set borrowing details and total borrowed amount
		sheet.setBorrowings(borrowingService.getLenderNameAndAmounts(user.getId()));
		sheet.setTotalBorrowed(borrowingService.getTotalBorrowed(user.getId()));

		// Set lending details and total lended amount
		sheet.setLendingData(lendingService.getBorrowerNameAndAmounts(user.getId()));
		sheet.setTotalLended(lendingService.getTotalLendedAmount(user.getId()));

		// Set total asset value and asset details
		sheet.setTotalAssetValue(assetService.TotalAssetValue(user.getId()));
		sheet.setAssets(assetService.findByUserId(user.getId()));

		// Set investment details
		sheet.setInvestments(investmentService.getUserInvestments(user.getId()));

		model.addAttribute("balanceSheet", sheet); // Add balanceSheet object to model

		return "balanceSheet"; // Return balanceSheet view
	}

}
