package com.pft.controller;

import java.sql.Date;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.pft.dao.CategoryDao;
import com.pft.dao.NotificationDao;
import com.pft.dao.TransactionDAO;
import com.pft.model.Budget;
import com.pft.model.Category;
import com.pft.model.Expense;
import com.pft.model.ExpenseTransaction;
import com.pft.model.RecurringExpense;
import com.pft.model.Transaction;
import com.pft.model.User;
import com.pft.service.BudgetService;
import com.pft.service.ExpensesService;
import com.pft.service.RecurringExpensesService;
import com.pft.util.Combine;
import com.pft.util.MessagesDTO;
import com.pft.util.TransactionUtil;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/expense")
public class ExpensesController {

	@Autowired
	CategoryDao categoryDao;

	@Autowired
	ExpensesService expenseService;

	@Autowired
	BudgetService budgetService;

	@Autowired
	NotificationDao notificationDao;

	@Autowired
	RecurringExpensesService recurringExpensesService;

	@Autowired
	TransactionDAO transactionDao;

	@Autowired
	MessagesDTO messagesDTO;

	@GetMapping
	public String expense(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		LocalDate currentdate = LocalDate.now();
		int currentDay = currentdate.getDayOfMonth();
		int currentMonth = currentdate.getMonthValue();
		int currentYear = currentdate.getYear();

		// daily expense
		double dayExpense = expenseService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentdate)).stream()
				.mapToDouble(Expense::getAmount).sum();

		double dayRecExpense = recurringExpensesService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentdate))
				.stream().mapToDouble(RecurringExpense::getAmount).sum();

		double totalDailyExpense = dayExpense + dayRecExpense;

		// monthly expense
		double monthlyExpense = expenseService.findByUserIdAndMonth(userId, currentYear, currentMonth).stream()
				.mapToDouble(Expense::getAmount).sum();

		double monthlyRecExpense = recurringExpensesService.findByUserIdAndMonth(userId, currentYear, currentMonth)
				.stream().mapToDouble(RecurringExpense::getAmount).sum();

		double totalMonthlyExpense = monthlyExpense + monthlyRecExpense;

		// yearly expense

		double yearlyExpense = expenseService.findByUserIdAndYear(userId, currentYear).stream()
				.mapToDouble(Expense::getAmount).sum();

		double yearlyRecExpense = recurringExpensesService.findByUserIdAndYear(userId, currentYear).stream()
				.mapToDouble(RecurringExpense::getAmount).sum();

		double totalYearlyExpense = yearlyExpense + yearlyRecExpense;

		model.addAttribute("todayExpense", totalDailyExpense);
		model.addAttribute("monthlyExpense", totalMonthlyExpense);
		model.addAttribute("yearlyexpense", totalYearlyExpense);
		return "expense/expense";
	}

	@GetMapping("/add")
	public String showAddExpenseForm(Model model) {
		List<Category> expenseCategories = categoryDao.getExpCategories();
		model.addAttribute("categories", expenseCategories);
		return "expense/addExpense";
	}

	@PostMapping("/save")
	public String submitExpense(@RequestParam("amount") double amount, @RequestParam("categoryId") int categoryId,
			@RequestParam("description") String description, @RequestParam("type") String isRecurring,
			@RequestParam(value = "frequency", required = false) String frequency,
			@RequestParam(value = "date", required = false) String date, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Date today = Date.valueOf(date);
		RecurringExpense ri = null;
		Expense expense = null;
		try {
			if (isRecurring.equals("RECURRING")) {
				ri = new RecurringExpense();
				ri.setUserId(userId);
				ri.setCategoryId(categoryId);
				ri.setAmount(amount);
				ri.setFrequency(frequency);
				ri.setDate(today);
				ri.setDescription(description);
				recurringExpensesService.addRecurringExpense(ri);
			} else {
				expense = new Expense();
				expense.setUserId(userId);
				expense.setCategoryId(categoryId);
				expense.setAmount(amount);
				expense.setDate(today);
				expense.setDescription(description);

				expense = expenseService.saveRegularExpense(expense);
				Transaction txn = new Transaction();
				txn.setUserId(userId);
				txn.setType("EXPN");
				txn.setAmount(amount);
				txn.setDate(today);
				txn.setRefId(expense.getId());
				transactionDao.logTransaction(txn);
			}
			// Optional: set reference to expense ID if needed

			List<Budget> budgets = budgetService.getBudgetsByUserId(userId);
			Map<Integer, String> categoryMap = categoryDao.categoryMap("EXPN");
			List<Category> categories = categoryDao.getExpCategories();
			Map<Integer, Double> categoryExpenses = new HashMap<>();
			LocalDate todayNotify = LocalDate.now();
			for (Budget budget : budgets) {
				double budgetAmount = budget.getAmount();
				double expense1 = budgetService.getTotalExpenses(userId, budget.getCategoryId(), todayNotify);
				if (expense1 > budgetAmount) {
					String msg = "⚠️ Budget exceeded for " + categoryMap.get(budget.getCategoryId()) + "! at "
							+ LocalDate.now().toString();
					notificationDao.createBudgetExceededNotificationIfNotExists(userId, msg,
							LocalDate.now().getMonthValue(), LocalDate.now().getYear());
				}
			}

			return "redirect:/expense/addExpense?success=true";
		} catch (Exception e) {
			e.printStackTrace();
		}
		return "redirect:/expense/addExpense?success=false";
	}

	@GetMapping("/addExpense")
	public String getExpense(Model model, HttpServletRequest request) {
		model.addAttribute("messageDto", messagesDTO);
		String success = request.getParameter("success");
		model.addAttribute("success", success);
		List<Category> expenseCategories = categoryDao.getExpCategories();
		model.addAttribute("categories", expenseCategories);
		return "expense/addExpense";
	}

	@GetMapping("/chartData/{view}")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> getExpenseChartData(@PathVariable("view") String view,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Combine com = new Combine();

		LocalDate currentDate = LocalDate.now();

		int currentDay = currentDate.getDayOfMonth();
		int currentMonth = currentDate.getMonthValue();
		int currentYear = currentDate.getYear();

		List<Expense> expenseList = null;
		List<RecurringExpense> recurringexpenseList = null;

		if (view.equals("yearly")) {
			expenseList = expenseService.findByUserIdAndYear(userId, currentYear);
			recurringexpenseList = recurringExpensesService.findByUserIdAndYear(userId, currentYear);
		} else if (view.equals("monthly")) {
			expenseList = expenseService.findByUserIdAndMonth(userId, currentYear, currentMonth);
			recurringexpenseList = recurringExpensesService.findByUserIdAndMonth(userId, currentYear, currentMonth);
		} else {
			expenseList = expenseService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
			recurringexpenseList = recurringExpensesService.findByUserIdAndSelectedDate(userId,
					Date.valueOf(currentDate));
		}

		// Combine and sort the expense and recurring expense lists
		List<Combine> combinedList = com.combineAndSortExpense(expenseList, recurringexpenseList);

		// Prepare the data for the chart
		Map<String, Object> chartData = com.prepareChartData(combinedList);

		// Return the chart data as JSON to the frontend
		return ResponseEntity.ok(chartData);
	}

	@GetMapping("/expenseTransaction")
	public String incomeTransactions(Model model) {
		// Just load the categories for the dropdowns
		Map<Integer, String> categoryMap = categoryDao.categoryMap("EXPN");
		model.addAttribute("categoryMap", categoryMap);

		return "expense/expenseTransactions";
	}

	@RequestMapping("/expenseTransactions")
	@ResponseBody
	public List<ExpenseTransaction> expenseTransactions(@RequestBody Map<String, String> params,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		String filterDate = params.get("filterDate");
		String view = params.get("singleDateFilter");
		String categoryId = params.get("singleDateCategory");

		Map<Integer, String> categoryMap = categoryDao.categoryMap("EXPN");
		TransactionUtil transactionUtil = new TransactionUtil();

		LocalDate currentDate = LocalDate.now();

		int currentDay = currentDate.getDayOfMonth();
		int currentMonth = currentDate.getMonthValue();
		int currentYear = currentDate.getYear();

		if (filterDate != null && !filterDate.equals("")) {
			currentDate = LocalDate.parse(filterDate);
			currentDay = currentDate.getDayOfMonth();
			currentMonth = currentDate.getMonthValue();
			currentYear = currentDate.getYear();
		}

		List<Expense> expenseList = null;
		List<RecurringExpense> recurringExpenseList = null;

		if (view == null || view.equals("day")) {
			expenseList = expenseService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
			recurringExpenseList = recurringExpensesService.findByUserIdAndSelectedDate(userId,
					Date.valueOf(currentDate));
		} else if (view.equals("month")) {
			expenseList = expenseService.findByUserIdAndMonth(userId, currentYear, currentMonth);
			recurringExpenseList = recurringExpensesService.findByUserIdAndMonth(userId, currentYear, currentMonth);
		} else if (view.equals("year")) {
			expenseList = expenseService.findByUserIdAndYear(userId, currentYear);
			recurringExpenseList = recurringExpensesService.findByUserIdAndYear(userId, currentYear);
		}
		List<ExpenseTransaction> expenseTransactions = transactionUtil.combineExpenseLists(expenseList,
				recurringExpenseList,
				categoryId != null && !categoryId.equals("") ? Integer.parseInt(categoryId) : null);

		transactionUtil.sortExpenseByDate(expenseTransactions);
		return expenseTransactions;
	}

	@RequestMapping("/expenseTransactionsRange")
	@ResponseBody
	public List<ExpenseTransaction> expenseTransactionsByRange(@RequestBody Map<String, String> params,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();

		String start = params.get("startDate");
		String end = params.get("endDate");
		String categoryId = params.get("rangeDateCategory");

		Map<Integer, String> categoryMap = categoryDao.categoryMap("EXPN");
		TransactionUtil transactionUtil = new TransactionUtil();

		Date startDate = null;
		Date endDate = null;

		if (start != null && end != null && !start.equals("") && !end.equals("")) {
			startDate = Date.valueOf(LocalDate.parse(start));
			endDate = Date.valueOf(LocalDate.parse(end));
		}

		List<Expense> expenseList = null;
		List<RecurringExpense> recurringexpenseList = null;

		expenseList = expenseService.findByUserIdAndDateRange(userId, startDate, endDate);
		recurringexpenseList = recurringExpensesService.findByUserIdAndDateRange(userId, startDate, endDate);

		List<ExpenseTransaction> expenseTransactions = transactionUtil.combineExpenseLists(expenseList,
				recurringexpenseList,
				categoryId != null && !categoryId.equals("") ? Integer.parseInt(categoryId) : null);

		transactionUtil.sortExpenseByDate(expenseTransactions);
		return expenseTransactions;
	}

	@RequestMapping("/updateExpense")
	public String updateexpense(@RequestParam("id") int id, @RequestParam("type") String type,
			@RequestParam("amount") double amount, @RequestParam("categoryId") int categoryId,
			@RequestParam("description") String description, @RequestParam("date") String date,
			@RequestParam(value = "frequency", required = false) String frequency, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();

		Date sqlDate = Date.valueOf(date);

		if (type.equals("Regular")) {
			Expense expense = new Expense();
			expense.setId(id);
			expense.setUserId(userId);
			expense.setAmount(amount);
			expense.setCategoryId(categoryId);
			expense.setDescription(description);
			expense.setDate(sqlDate);

			expenseService.update(expense);
		} else if (type.equals("Recurrent") && frequency != null) {
			RecurringExpense recurringexpense = new RecurringExpense();
			recurringexpense.setId(id);
			recurringexpense.setUserId(userId);
			recurringexpense.setAmount(amount);
			recurringexpense.setCategoryId(categoryId);
			recurringexpense.setDescription(description);
			recurringexpense.setDate(sqlDate);
			recurringexpense.setFrequency(frequency);
			recurringExpensesService.update(recurringexpense);
		}

		return "redirect:expenseTransaction";
	}

	@RequestMapping("/editExpensePage")
	public String editexpensePage() {
		return "expense/editExpense";
	}

	@RequestMapping("/editExp")
	@ResponseBody
	public String editForm(@RequestBody ExpenseTransaction expenseTransaction, Model model, HttpSession httpSession) {
		Map<Integer, String> categoryMap = categoryDao.categoryMap("EXPN");
		try {
			httpSession.setAttribute("editTransaction", expenseTransaction);
			httpSession.setAttribute("categoryMap", categoryMap);
		} catch (Exception e) {
			return "failed";
		}
		return "success";
	}

	@PostMapping("/deleteExp")
	@ResponseBody
	public String deleteExpense(@RequestBody ExpenseTransaction expenseTransaction) {
		try {
			if ((expenseTransaction.getType()).equals("Regular")) {
				expenseService.delete(expenseTransaction.getId());
			} else {
				recurringExpensesService.delete(expenseTransaction.getId());
			}
		} catch (Exception e) {
			return "failed";
		}
		return "success";
	}

	@PostMapping("/uploadExpenseExcel")
	public String uploadIncomeExcel(@RequestParam("file") MultipartFile file, RedirectAttributes redirectAttributes,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		if (!file.isEmpty()) {
			try {
				// Call your Excel processing method here
				expenseService.processExcelFile(file, userId);
			} catch (Exception e) {
				redirectAttributes.addFlashAttribute("errorMessage", "Error processing Excel file: " + e.getMessage());
				return "redirect:/income/addInc";
			}
		} else {
			redirectAttributes.addFlashAttribute("errorMessage", "No file selected.");
			return "redirect:/income/addInc";
		}

		return "redirect:/income/incomeTransaction"; // Redirect to the page where you want to show the message
	}

}