package com.pft.controller;

import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.pft.dao.CategoryDao;
import com.pft.model.Budget;
import com.pft.model.Category;
import com.pft.model.Expense;
import com.pft.model.User;
import com.pft.service.BudgetService;
import com.pft.service.CategoryService;
import com.pft.service.ExpensesService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/budgets")
public class BudgetController {

	@Autowired
	CategoryDao categoryDao;

	@Autowired
	private BudgetService budgetService;

	@Autowired
	private ExpensesService expenseService;

	@Autowired
	private CategoryService categoryService;

	private List<Budget> budgets;
	private List<Category> categories;
	private Map<Integer, String> categoryMap;
	private Map<Integer, Double> categoryExpenses;

	// Show all budgets
	@GetMapping
	public String home(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId(); // Ideally, get from session
		prepareBudgetPageModel(model, userId);
		return "budget/budgets";
	}

	// Show add budget form
	@GetMapping("/addBudgetForm")
	public String showAddBudgetForm(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		model.addAttribute("categories", categoryService.getExpCategories());
		return "budgets";
	}

	// Delete budget
	@RequestMapping("/deleteBudget")
	public String deleteBudget(@RequestParam("id") int id) {
		budgetService.deleteBudget(id);
		return "redirect:/budgets";
	}

	// Update budget
	@RequestMapping("/updateBudget")
	public String updateBudget(@RequestParam("id") int id, @RequestParam("amount") double amount,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		Budget budget = budgetService.getBudgetById(id);
		budget.setUserId(user.getId()); // Ideally from session
		budget.setAmount(amount);
		budgetService.updateBudget(budget);
		return "redirect:/budgets";
	}

	// Add new budget with validation
	@RequestMapping("/saveBudget")
	public String addBudget(@RequestParam("categoryid") int cid, @RequestParam("amount") double amount, Model model,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId(); // Ideally, from session
		Date sqlDate = Date.valueOf(LocalDate.now());

		Budget existingBudget = budgetService.getBudgetByCategoryAndMonth(userId, cid, sqlDate);

		if (existingBudget != null) {
			model.addAttribute("error", "Budget for this category and month already exists.");
			prepareBudgetPageModel(model, userId);
			return "budget/budgets";
		}

		Budget budget = new Budget();
		budget.setUserId(userId);
		budget.setCategoryId(cid);
		budget.setAmount(amount);
		budget.setMonth(Date.valueOf(LocalDate.now()));

		budgetService.addBudget(budget);
		model.addAttribute("budget", budget);
		prepareBudgetPageModel(model, userId);

		return "budget/saveBudget"; // This goes to saveBudget.jsp
	}

	// Return data for chart
	@GetMapping("/budgetChartData")
	@ResponseBody
	public ResponseEntity<List<Map<String, Object>>> getMonthlyBudgetChartData(HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		LocalDate currentDate = LocalDate.now();
		int currentMonth = currentDate.getMonthValue();
		int currentYear = currentDate.getYear();

		List<Budget> budgetList = budgetService.getBudgetsByUserId(userId);
		List<Expense> expenseList = expenseService.findByUserIdAndMonth(userId, currentYear, currentMonth);

		Map<Integer, String> categoryIdToNameMap = new HashMap<>();
		for (Category category : categoryService.getCategories()) {
			categoryIdToNameMap.put(category.getId(), category.getName());
		}

		Map<Integer, Double> categoryBudgetMap = new HashMap<>();
		for (Budget budget : budgetList) {
			categoryBudgetMap.put(budget.getCategoryId(), budget.getAmount());
		}

		Map<Integer, Double> categoryExpenseMap = new HashMap<>();
		for (Expense expense : expenseList) {
			int categoryId = expense.getCategoryId();
			double amount = expense.getAmount();
			categoryExpenseMap.put(categoryId, categoryExpenseMap.getOrDefault(categoryId, 0.0) + amount);
		}

		List<Map<String, Object>> chartData = new ArrayList<>();
		for (Map.Entry<Integer, Double> entry : categoryBudgetMap.entrySet()) {
			Integer categoryId = entry.getKey();
			String categoryName = categoryIdToNameMap.getOrDefault(categoryId, "Unknown");
			double budgetAmount = entry.getValue();
			double expenseAmount = categoryExpenseMap.getOrDefault(categoryId, 0.0);

			Map<String, Object> data = new HashMap<>();
			data.put("category", categoryName);
			data.put("budgetAmount", budgetAmount);
			data.put("expenseAmount", expenseAmount);
			chartData.add(data);
		}

		Collections.sort(chartData, (a, b) -> (Double.parseDouble(String.valueOf(b.get("expenseAmount")))
				- Double.parseDouble(String.valueOf(a.get("expenseAmount")))) > 0 ? 1 : -1);
		List<Map<String, Object>> data = chartData.subList(0, chartData.size() >= 4 ? 4 : chartData.size());
		return ResponseEntity.ok(data);
	}

	// ✅ Helper method to reduce duplication
	private void prepareBudgetPageModel(Model model, int userId) {
		budgets = budgetService.getBudgetsByUserId(userId);
		categories = categoryDao.getExpCategories();
		categoryMap = categoryDao.categoryMap("EXPN");

		LocalDate now = LocalDate.now();
		categoryExpenses = new HashMap<>();
		for (Budget budget : budgets) {
			categoryExpenses.put(budget.getCategoryId(),
					budgetService.getTotalExpenses(userId, budget.getCategoryId(), now));
		}

		model.addAttribute("budgets", budgets);
		model.addAttribute("categories", categories);
		model.addAttribute("categoryExpenses", categoryExpenses);
		model.addAttribute("categoryMap", categoryMap);
	}
}
