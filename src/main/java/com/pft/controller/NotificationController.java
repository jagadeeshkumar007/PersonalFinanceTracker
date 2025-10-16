package com.pft.controller;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.dao.NotificationDao;
import com.pft.model.Lending;
import com.pft.model.LendingReceivedPayment;
import com.pft.model.Loan;
import com.pft.model.Notification;
import com.pft.model.SavingsContribution;
import com.pft.model.SavingsGoal;
import com.pft.model.User;
import com.pft.service.LendingService;
import com.pft.service.LoanService;
import com.pft.service.SavingsGoalService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/notifications")
public class NotificationController {

	@Autowired
	NotificationDao notificationDao;

	@Autowired
	SavingsGoalService savingsGoalService;

	@Autowired
	LoanService loanService;

	@Autowired
	LendingService lendingService;

	@GetMapping
	@ResponseBody
	public List<Notification> getNotifications(HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		savingGoalNotifications(userId);
		loanNotifications(userId);
		lendingNotifications(userId);
		return notificationDao.getNotificationsByUserId(userId);
	}

	@PutMapping("/read")
	@ResponseBody
	public ResponseEntity<String> markAsRead(@RequestParam("id") int id, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		try {
			boolean success = notificationDao.markNotificationAsRead(id);
			if (success) {
				return new ResponseEntity<>("Notification marked as read", HttpStatus.OK);
			} else {
				return new ResponseEntity<>("Notification not found or access denied", HttpStatus.NOT_FOUND);
			}
		} catch (Exception e) {
			return new ResponseEntity<>("Error marking notification as read: " + e.getMessage(),
					HttpStatus.INTERNAL_SERVER_ERROR);
		}
	}

	@DeleteMapping("/dismiss")
	@ResponseBody
	public ResponseEntity<String> dismissNotification(@RequestParam("id") int id) {

		try {
			boolean success = notificationDao.deleteNotification(id);
			if (success) {
				return new ResponseEntity<>("Notification dismissed", HttpStatus.OK);
			} else {
				return new ResponseEntity<>("Notification not found or access denied", HttpStatus.NOT_FOUND);
			}
		} catch (Exception e) {
			return new ResponseEntity<>("Error dismissing notification: " + e.getMessage(),
					HttpStatus.INTERNAL_SERVER_ERROR);
		}
	}

	private void savingGoalNotifications(int userId) {
		List<SavingsGoal> goals = savingsGoalService.getAllSavingsGoals(userId);

		// Build alert map
		for (SavingsGoal goal : goals) {
			BigDecimal totalContributed = savingsGoalService.getContributionsByGoalId(goal.getSvgId()).stream()
					.map(SavingsContribution::getAmount).reduce(BigDecimal.ZERO, BigDecimal::add);

			LocalDate today = LocalDate.now();
			LocalDate deadline = goal.getSvgDeadline().toLocalDate();
			long daysUntilDeadline = ChronoUnit.DAYS.between(today, deadline);

			boolean targetNotReached = totalContributed.compareTo(goal.getSvgTargetAmount()) < 0;

			String msg = "";
			// Alert for specific days before deadline
			if (targetNotReached && (daysUntilDeadline == 2 || daysUntilDeadline == 10 || daysUntilDeadline == 15
					|| daysUntilDeadline == 30)) {
				msg = "SavingGoal " + goal.getSvgName() + " " + daysUntilDeadline + " day(s) left! Target not reached ("
						+ LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}
			// Missed the deadline and target not reached
			if (daysUntilDeadline < 0 && targetNotReached) {
				msg = "SavingGoal " + goal.getSvgName() + "❌ Deadline passed. Target not reached ("
						+ LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}

			if (savingsGoalService.getMonthlyCount(goal.getSvgId()) == 0) {
				msg = "SavingGoal : This month you haven't contributed for SavingGoal " + goal.getSvgName() + " ("
						+ LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}
		}
	}

	private void lendingNotifications(int userId) {
		List<Lending> lendings = lendingService.getLendingsByUserId(userId);

		for (Lending lending : lendings) {
			LocalDate today = LocalDate.now();
			LocalDate deadline = lending.getExpected_return_date().toLocalDate();
			long daysUntilDeadline = ChronoUnit.DAYS.between(today, deadline);
			boolean targetNotReached = lendingService.getPaymentsByLendingId(lending.getLending_id()).stream()
					.mapToDouble(LendingReceivedPayment::getAmount_received).sum() >= lending.getAmount();

			if (daysUntilDeadline < 0 && targetNotReached) {
				String msg = "Lending : Deadline crossed Payment not received" + lending.getLending_id()
						+ " from Borrower " + lending.getBorrower_name() + " (" + LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}

			if (daysUntilDeadline == 2 || daysUntilDeadline == 10) {
				String msg = "Lending : " + lending.getLending_id() + " Only " + daysUntilDeadline
						+ " day(s) left! for expected return date (" + LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}

			if (lendingService.getMonthlyCount(lending.getLending_id()) == 0) {
				String msg = "Lending : This month you haven't recieved payment for Borrower " + lending.getLending_id()
						+ " from Borrower " + lending.getBorrower_name() + " (" + LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}
		}

	}

	private void loanNotifications(int userId) {
		List<Loan> loans = loanService.getLoansByUserId(userId);

		for (Loan loan : loans) {
			if (loanService.getMonthlyCount(loan.getLoan_id()) == 0) {
				String msg = "Loan : This month you haven't made payment for Loan " + loan.getLoan_id() + " from Bank "
						+ loan.getBank_name() + " (" + LocalDate.now().toString() + ")";
				notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
						LocalDate.now().getMonthValue(), LocalDate.now().getYear());
			}
		}
	}

}
