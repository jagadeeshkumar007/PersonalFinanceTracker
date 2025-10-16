package com.pft.controller;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.model.Transaction;
import com.pft.model.User;
import com.pft.model.UserRelationship;
import com.pft.service.TransactionService;
import com.pft.service.UserRelationshipService;
import com.pft.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/transaction")
public class TransactionController {

	@Autowired
	private TransactionService transactionService;

	@Autowired
	private UserRelationshipService userRelationshipService;

	@Autowired
	private UserService userService;

	@GetMapping("/api/transactions")
	@ResponseBody
	public List<Transaction> getFilteredTransactions(@RequestParam(name = "type", required = false) String type,
			@RequestParam(name = "from", required = false) String from,
			@RequestParam(name = "to", required = false) String to, HttpSession httpSession) {

		User user = (User) httpSession.getAttribute("user");
		List<UserRelationship> relationships = userRelationshipService.getAcceptedRelationships(user.getId());

		try {
			// Parse the date inputs
			Date fromDate = (from != null && !from.isEmpty()) ? Date.valueOf(from) : null;
			Date toDate = (to != null && !to.isEmpty()) ? Date.valueOf(to) : null;
			List<Transaction> transactions = new ArrayList<>();
			transactions.addAll(transactionService.getFilteredTransactions(fromDate, toDate, type, user.getId()));
			for (UserRelationship rel : relationships) {
				transactions.addAll(
						transactionService.getFilteredTransactions(fromDate, toDate, type, rel.getRelatedUserId()));
				String name = userService.findById(rel.getRelatedUserId()).get().getName();
				rel.setUserName(name);
			}

			// Fetch and return filtered transactions
			return transactions;
		} catch (Exception e) {
			e.printStackTrace();
			return new ArrayList<>();
		}
	}

	// View endpoint to show the transactions page
	@GetMapping("/transactions")
	public String transactionsPage() {
		return "transactions/transactions";
	}
}
