package com.pft.controller;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.model.Investment;
import com.pft.service.InvestmentService;

@Controller
@RequestMapping("/investments")
public class InvestmentController {

	@Autowired
	private InvestmentService investmentService;

	@GetMapping
	public String home() {
		return "investment/investment";
	}

	// Get all investments for a specific user
	@GetMapping("/{userId}")
	@ResponseBody
	public List<Investment> getInvestments(@PathVariable("userId") int userId) {
		return investmentService.getUserInvestments(userId);
	}

	// Add a new investment
	@PostMapping
	@ResponseBody
	public ResponseEntity<String> addInvestment(@RequestParam("userId") int userId, @RequestParam("name") String name,
			@RequestParam("amount") double amount, @RequestParam("currentValue") double currentValue,
			@RequestParam("investmentDate") String date, @RequestParam("description") String description) {
		Investment inv = new Investment();
		inv.setUserId(userId);
		inv.setName(name);
		inv.setAmount(amount);
		inv.setCurrentValue(currentValue);
		inv.setInvestmentDate(Date.valueOf(LocalDate.parse(date)));
		inv.setDescription(description);

		investmentService.addInvestment(inv);
		return ResponseEntity.ok("Investment added successfully");
	}

	// Update an existing investment
	@PutMapping
	@ResponseBody
	public ResponseEntity<String> updateInvestment(@RequestParam("id") int id, @RequestParam("userId") int userId,
			@RequestParam("name") String name, @RequestParam("amount") double amount,
			@RequestParam("currentValue") double currentValue, @RequestParam("investmentDate") String date,
			@RequestParam("description") String description) {
		Investment inv = new Investment();
		inv.setId(id);
		inv.setUserId(userId);
		inv.setName(name);
		inv.setAmount(amount);
		inv.setCurrentValue(currentValue);
		inv.setInvestmentDate(Date.valueOf(LocalDate.parse(date)));
		inv.setDescription(description);
		investmentService.updateInvestment(inv);
		return ResponseEntity.ok("Investment updated successfully");
	}

	// Delete an investment by ID
	@DeleteMapping("/{id}")
	@ResponseBody
	public ResponseEntity<String> deleteInvestment(@PathVariable("id") int id) {
		investmentService.deleteInvestment(id);
		return ResponseEntity.ok("Investment deleted successfully");
	}
}
