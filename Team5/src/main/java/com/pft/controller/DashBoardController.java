package com.pft.controller;

import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.dao.CategoryDao;
import com.pft.dao.NotificationDao;
import com.pft.model.Asset;
import com.pft.model.BankAccount;
import com.pft.model.Borrowing;
import com.pft.model.Category;
import com.pft.model.Expense;
import com.pft.model.Income;
import com.pft.model.RecurringExpense;
import com.pft.model.RecurringIncome;
import com.pft.model.Transaction;
import com.pft.model.User;
import com.pft.service.AssetService;
import com.pft.service.BankAccountService;
import com.pft.service.BorrowingService;
import com.pft.service.ExpensesService;
import com.pft.service.IncomeService;
import com.pft.service.LendingService;
import com.pft.service.LoanService;
import com.pft.service.RecurringExpensesService;
import com.pft.service.RecurringIncomeService;
import com.pft.service.SavingsGoalService;
import com.pft.service.TransactionService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/dashboard")
public class DashBoardController {

	@Autowired
	IncomeService incomeService;
	@Autowired
	RecurringIncomeService recurringIncomeService;
	@Autowired
	ExpensesService expenseService;
	@Autowired
	RecurringExpensesService recurringExpensesService;
	@Autowired
	AssetService assetService;
	@Autowired
	BankAccountService bankAccountService;
	@Autowired
	TransactionService transactionService;
	@Autowired
	CategoryDao categoryDao;
	@Autowired
	LoanService loanService;
	@Autowired
	LendingService lendingService;
	@Autowired
	BorrowingService borrowingService;
	@Autowired
	SavingsGoalService savingsGoalService;
	@Autowired
	NotificationDao notificationDao;

	@RequestMapping("")
	public String dashBoard(Model model) {
		return "dashboard";
	}

	@PostMapping("/summary")
	@ResponseBody
	public Map<String, Object> summary(@RequestBody Map<String, String> params, HttpSession httpSession) {
		Map<String, Object> summaryMap = new HashMap<>();
		String from = params.get("fromDate");
		String to = params.get("toDate");
		LocalDate fromDate = LocalDate.parse(from);
		LocalDate toDate = LocalDate.parse(to);
		User user = (User) httpSession.getAttribute("user");

		Double totalIncome = incomeService.getTotalIncomeByUserIdAndDateRange(user.getId(), Date.valueOf(fromDate),
				Date.valueOf(toDate))
				+ recurringIncomeService
						.findByUserIdAndDateRange(user.getId(), Date.valueOf(fromDate), Date.valueOf(toDate)).stream()
						.mapToDouble(RecurringIncome::getAmount).sum();
		Double totalExpenses = expenseService
				.findByUserIdAndDateRange(user.getId(), Date.valueOf(fromDate), Date.valueOf(toDate)).stream()
				.mapToDouble(Expense::getAmount).sum()
				+ recurringExpensesService
						.findByUserIdAndDateRange(user.getId(), Date.valueOf(fromDate), Date.valueOf(toDate)).stream()
						.mapToDouble(RecurringExpense::getAmount).sum();
		Double totalSavings = bankAccountService.getAccountsByUserId(user.getId()).stream()
				.mapToDouble(BankAccount::getAccBalance).sum();
		Double totalAssets = assetService.findByUserId(user.getId()).stream().mapToDouble(Asset::getValue).sum();
		Integer transactionCount = transactionService
				.findByDateRange(user.getId(), Date.valueOf(fromDate), Date.valueOf(toDate)).size();
		Double totalLoans = loanService.getTotalLoanAmountByUserId(user.getId());
		Double totalLendings = lendingService.getTotalLendingAmountByUserId(user.getId());
		List<Borrowing> borrowings = borrowingService.getBorrowingsByUserId(user.getId());
		Double totalBorrowings = 0.0;
		for (Borrowing borrowing : borrowings) {
			totalBorrowings += borrowingService.getTotalPaymentsForBorrowing(borrowing.getBorrowing_id());
		}
		summaryMap.put("totalIncome", totalIncome);
		summaryMap.put("totalExpenses", totalExpenses);
		summaryMap.put("totalSavings", totalSavings);
		summaryMap.put("totalAssets", totalAssets);
		summaryMap.put("transactionCount", transactionCount);
		summaryMap.put("totalLoans", totalLoans);
		summaryMap.put("totalLendings", totalLendings);
		summaryMap.put("totalBorrowings", totalBorrowings);
		return summaryMap;
	}

	@GetMapping("/income-expense-chart")
	@ResponseBody
	public Map<String, List<Double>> incomeExpenseChart(HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Map<String, List<Double>> incomeExpenses = new HashMap<>();
		LocalDate currentDate = LocalDate.now();
		incomeExpenses.putIfAbsent("income", new ArrayList<>());
		incomeExpenses.putIfAbsent("expense", new ArrayList<>());
		int currentYear = currentDate.getYear();
		for (int i = 1; i <= 12; i++) {
			double income = incomeService.findByUserIdAndMonth(userId, currentYear, i).stream()
					.mapToDouble(Income::getAmount).sum()
					+ recurringIncomeService.findByUserIdAndMonth(userId, currentYear, i).stream()
							.mapToDouble(RecurringIncome::getAmount).sum();
			double expense = expenseService.findByUserIdAndMonth(userId, currentYear, i).stream()
					.mapToDouble(Expense::getAmount).sum()
					+ recurringExpensesService.findByUserIdAndMonth(userId, currentYear, i).stream()
							.mapToDouble(RecurringExpense::getAmount).sum();
			incomeExpenses.get("income").add(income);
			incomeExpenses.get("expense").add(expense);
		}
		return incomeExpenses;
	}

	@PostMapping("/expense-category-chart")
	@ResponseBody
	public Map<String, Double> expenseCategory(@RequestBody Map<String, String> params, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		String from = params.get("fromDate");
		String to = params.get("toDate");
		Map<String, Double> expenses = new HashMap<>();
		List<Category> categories = categoryDao.getExpCategories();
		for (Category category : categories) {
			double expense = expenseService.getTotalExpenseByUserIdAndDateRangeAndCategory(userId, Date.valueOf(from),
					Date.valueOf(to), category.getId())
					+ recurringExpensesService.getTotalExpenseByUserIdAndDateRangeAndCategory(userId,
							Date.valueOf(from), Date.valueOf(to), userId);
			expenses.put(category.getName(), expense);
		}
		return expenses;
	}

	@GetMapping("/recent-transactions")
	@ResponseBody
	public List<Transaction> recentTransactions(HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		return transactionService.getLastThreeTransactionsByUser(userId);
	}

}
