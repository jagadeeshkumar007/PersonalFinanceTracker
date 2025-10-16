package com.pft.controller;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.pft.dao.NotificationDao;
import com.pft.model.BankAccount;
import com.pft.model.SavingsContribution;
import com.pft.model.SavingsGoal;
import com.pft.model.User;
import com.pft.service.BankAccountService;
import com.pft.service.SavingsGoalService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/savings")
public class SavingsGoalController {

	@Autowired
	private SavingsGoalService savingsGoalService;

	@Autowired
	private BankAccountService bankAccountService;

	@Autowired
	private NotificationDao notificationDao;

	@GetMapping("/addGoal")
	public String showAddGoalForm(HttpServletRequest request, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		List<BankAccount> bankAccounts = savingsGoalService.getBankAccounts(user.getId());
		List<SavingsGoal> goals = savingsGoalService.getAllSavingsGoals(user.getId());

		// Build alert map
		Map<Integer, String> alerts = new HashMap<>();

		for (SavingsGoal goal : goals) {

			BigDecimal totalContributed = savingsGoalService.getContributionsByGoalId(goal.getSvgId()).stream()
					.map(SavingsContribution::getAmount).reduce(BigDecimal.ZERO, BigDecimal::add);

			LocalDate today = LocalDate.now();
			LocalDate deadline = goal.getSvgDeadline().toLocalDate();

			long daysUntilDeadline = ChronoUnit.DAYS.between(today, deadline);

			boolean targetNotReached = totalContributed.compareTo(goal.getSvgTargetAmount()) < 0;

			// Alert for specific days before deadline
			if (targetNotReached && (daysUntilDeadline == 2 || daysUntilDeadline == 10 || daysUntilDeadline == 15
					|| daysUntilDeadline == 30)) {
				alerts.put(goal.getSvgId(), "⚠️ Only " + daysUntilDeadline + " day(s) left! Target not reached.");
			}

			// Missed the deadline and target not reached
			if (daysUntilDeadline < 0 && targetNotReached) {
				alerts.put(goal.getSvgId(), "❌ Deadline passed. Target not reached.");
			}
		}

		request.setAttribute("bankAccounts", bankAccounts);
		request.setAttribute("goals", goals);
		request.setAttribute("alerts", alerts); // Pass alerts to JSP

		return "savings/addGoal";
	}

	@PostMapping("/createGoal")
	public String addSavingsGoal(@RequestParam("goalName") String goalName,
			@RequestParam("targetAmount") BigDecimal targetAmount, @RequestParam("deadline") String deadline,
			@RequestParam("description") String description, @RequestParam("svgAccName") int svgAccName,
			HttpServletRequest request) {

		// Fetch the acc_id based on account name (svgAccName)
		// If the account is not found, throw an exception or handle as needed

		// Create a new SavingsGoal object and set its values
		SavingsGoal savingsGoal = new SavingsGoal();
		savingsGoal.setSvgName(goalName);
		savingsGoal.setSvgTargetAmount(targetAmount);
		savingsGoal.setSvgDeadline(java.sql.Date.valueOf(deadline));
		savingsGoal.setSvgDesc(description);
		savingsGoal.setSvgAccName(bankAccountService.getAccount(svgAccName).getAccName());
		savingsGoal.setSvgAccId(svgAccName);

		// Call the service to add the savings goal
		savingsGoalService.addSavingsGoal(savingsGoal);

		// Redirect back to the same page to see the updated goals
		return "redirect:/savings/addGoal";
	}

	@GetMapping("/deleteGoal")
	public String deleteGoal(@RequestParam("svgId") int svgId) {
		savingsGoalService.deleteSavingsGoal(svgId);
		return "redirect:/savings/addGoal"; // Redirect back to view the updated list
	}

	@PostMapping("/editGoal")
	public String editGoal(@RequestParam("svgId") int svgId, @RequestParam("goalName") String goalName,
			@RequestParam("targetAmount") BigDecimal targetAmount, @RequestParam("deadline") String deadline,
			@RequestParam("description") String description, @RequestParam("svgAccName") int svgAccId,
			HttpServletRequest request) {

		// Fetch the acc_id based on account name
		// int userId = 1;

		SavingsGoal savingsGoal = new SavingsGoal();
		savingsGoal.setSvgId(svgId);
		savingsGoal.setSvgName(goalName);
		savingsGoal.setSvgTargetAmount(targetAmount);
		savingsGoal.setSvgDeadline(java.sql.Date.valueOf(deadline));
		savingsGoal.setSvgDesc(description);
		savingsGoal.setSvgAccId(svgAccId);
		savingsGoal.setSvgAccName(bankAccountService.getAccount(svgAccId).getAccName());
		savingsGoalService.updateSavingsGoal(savingsGoal);
		return "redirect:/savings/addGoal";
	}

	@GetMapping("/contributions")
	public String showContributionsForm(@RequestParam("svgId") int svgId, HttpServletRequest request) {
		// Fetch contributions for the given savings goal
		List<SavingsContribution> contributions = savingsGoalService.getContributionsByGoalId(svgId);
		System.out.println(contributions);
		BigDecimal totalContributed = contributions.stream().map(SavingsContribution::getAmount).reduce(BigDecimal.ZERO,
				BigDecimal::add);
		int amount = savingsGoalService.getAmount(svgId);
		SavingsGoal goal = savingsGoalService.getGoalById(svgId);
		request.setAttribute("totalContributed", totalContributed);

		BigDecimal remainingAmount = goal.getSvgTargetAmount().subtract(totalContributed);
		// Set goal id and contributions as request attributes
		request.setAttribute("svgId", svgId);
		request.setAttribute("contributions", contributions);
		request.setAttribute("remainingAmount", remainingAmount);
		request.setAttribute("targetAmount", amount);
		return "savings/contributions"; // The page where the form and list will be displayed
	}

	@PostMapping("/addContribution")
	public String addContribution(@RequestParam("svgId") int svgId, @RequestParam("amount") BigDecimal amount,
			@RequestParam("date") String date, HttpServletRequest request, HttpSession httpSession) {
		// Create the contribution object
		User user = (User) httpSession.getAttribute("user");
		SavingsContribution contribution = new SavingsContribution();
		contribution.setSvgId(svgId);
		contribution.setAmount(amount);
		contribution.setSvcDate(java.sql.Date.valueOf(date));

		// Save the contribution
		savingsGoalService.addContribution(contribution, user.getId());

		// Redirect to show the contributions page again with updated list
		return "redirect:/savings/contributions?svgId=" + svgId;
	}

	@GetMapping("/deleteContribution")
	public String deleteContribution(@RequestParam("svcId") int svcId, @RequestParam("svgId") int svgId) {
		savingsGoalService.deleteContribution(svcId); // Delete the contribution
		return "redirect:/savings/contributions?svgId=" + svgId;
	}

	@GetMapping("/editContribution")
	public String showEditContributionForm(@RequestParam("svcId") int svcId, @RequestParam("svgId") int svgId,
			HttpServletRequest request) {
		// Fetch the contribution to edit
		SavingsContribution contribution = savingsGoalService.getContributionById(svcId);
		request.setAttribute("contribution", contribution);
		request.setAttribute("svgId", svgId); // Pass goal id to the form for reference
		return "savings/editContribution"; // Show the edit form
	}

	@PostMapping("/updateContribution")
	public String updateContribution(@RequestParam("svcId") int svcId, @RequestParam("amount") double amount,
			@RequestParam("date") String date, @RequestParam("svgId") int svgId) {
		// Create a new contribution object with the updated data
		SavingsContribution updatedContribution = new SavingsContribution();
		updatedContribution.setSvcId(svcId);
		updatedContribution.setAmount(BigDecimal.valueOf(amount));
		updatedContribution.setSvcDate(java.sql.Date.valueOf(date));
		updatedContribution.setSvgId(svgId);

		// Update the contribution in the database
		savingsGoalService.updateContribution(updatedContribution);
		return "redirect:/savings/contributions?svgId=" + svgId; // Redirect to the contributions page
	}
}
