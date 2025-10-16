package com.pft.controller;

import java.sql.Date;
import java.time.LocalDate;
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
import com.pft.dao.TransactionDAO;
import com.pft.model.Category;
import com.pft.model.Income;
import com.pft.model.IncomeTransaction;
import com.pft.model.RecurringIncome;
import com.pft.model.Transaction;
import com.pft.model.User;
import com.pft.service.IncomeService;
import com.pft.service.RecurringIncomeService;
import com.pft.util.Combine;
import com.pft.util.MessagesDTO;
import com.pft.util.TransactionUtil;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/income")
public class IncomeController {

	@Autowired
	CategoryDao categoryDao;

	@Autowired
	IncomeService incomeService;

	@Autowired
	RecurringIncomeService recurringIncomeService;

	@Autowired
	TransactionDAO transactionDao;

	@Autowired
	MessagesDTO messagesDTO;

	@GetMapping
	public String income(Model model, HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();

		LocalDate currentDate = LocalDate.now();

		int currentDay = currentDate.getDayOfMonth();
		int currentMonth = currentDate.getMonthValue();
		int currentYear = currentDate.getYear();

		// day Income
		double dayIncome = incomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate)).stream()
				.mapToDouble(Income::getAmount).sum();
		double dayRecIncome = recurringIncomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate))
				.stream().mapToDouble(RecurringIncome::getAmount).sum();
		double totalDayIncome = dayIncome + dayRecIncome;

		// Month income
		double monthIncome = incomeService.findByUserIdAndMonth(userId, currentYear, currentMonth).stream()
				.mapToDouble(Income::getAmount).sum();
		double monthRecIncome = recurringIncomeService.findByUserIdAndMonth(userId, currentYear, currentMonth).stream()
				.mapToDouble(RecurringIncome::getAmount).sum();
		double totalMonthIncome = monthIncome + monthRecIncome;

		// Year Income
		double yearIncome = incomeService.findByUserIdAndYear(userId, currentYear).stream()
				.mapToDouble(Income::getAmount).sum();
		double yearRecIncome = recurringIncomeService.findByUserIdAndYear(userId, currentYear).stream()
				.mapToDouble(RecurringIncome::getAmount).sum();
		double totalYearIncome = yearIncome + yearRecIncome;

		model.addAttribute("todayIncome", totalDayIncome);
		model.addAttribute("monthIncome", totalMonthIncome);
		model.addAttribute("yearIncome", totalYearIncome);
		return "income/income";
	}

	@GetMapping("/addInc")
	public String showAddIncomeForm(Model model, HttpServletRequest request) {
		List<Category> incomeCategories = categoryDao.getIncomeCategories();
		model.addAttribute("categories", incomeCategories);
		model.addAttribute("messageDto", messagesDTO);
		String success = request.getParameter("success");
		model.addAttribute("success", success);
		return "income/addIncome"; // JSP path: /WEB-INF/views/income/add.jsp
	}

	@PostMapping("/add")
	public String submitIncome(@RequestParam("amount") double amount, @RequestParam("categoryId") int categoryId,
			@RequestParam("description") String description,
			@RequestParam(value = "type", required = false, defaultValue = "REGULAR") String isRecurring,
			@RequestParam(value = "frequency", required = false) String frequency,
			@RequestParam(value = "date", required = false) String date, HttpSession httpSession, Model model) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Date today = Date.valueOf(date);
		RecurringIncome ri = null;
		Income income = null;
		System.out.println(userId + "" + isRecurring);
		try {
			if (isRecurring.equals("RECURRING")) {
				ri = new RecurringIncome();
				ri.setUserId(userId);
				ri.setCategoryId(categoryId);
				ri.setAmount(amount);
				ri.setFrequency(frequency);
				ri.setDate(today);
				ri.setDescription(description);
				recurringIncomeService.addRecurringIncome(ri);
			} else {
				income = new Income();
				income.setUserId(userId);
				income.setCategoryId(categoryId);
				income.setAmount(amount);
				income.setDate(today);
				income.setDescription(description);

				income = incomeService.saveRegularIncome(income);
				Transaction txn = new Transaction();
				txn.setUserId(userId);
				txn.setType("INCM");
				txn.setAmount(amount);
				txn.setDate(today);
				txn.setRefId(income.getId());
				transactionDao.logTransaction(txn);

			}

			// Optional: set reference to income ID if needed

			model.addAttribute("messageDto", messagesDTO);
			return "redirect:/income/addInc?success=true";
		} catch (Exception e) {
			// TODO
		}
		return "redirect:/income/addInc?success=false";
	}

	@GetMapping("/chartData/{view}")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> getIncomeChartData(@PathVariable("view") String view,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Combine com = new Combine();

		LocalDate currentDate = LocalDate.now();

		int currentDay = currentDate.getDayOfMonth();
		int currentMonth = currentDate.getMonthValue();
		int currentYear = currentDate.getYear();

		List<Income> incomeList = null;
		List<RecurringIncome> recurringIncomeList = null;

		if (view.equals("yearly")) {
			incomeList = incomeService.findByUserIdAndYear(userId, currentYear);
			recurringIncomeList = recurringIncomeService.findByUserIdAndYear(userId, currentYear);
		} else if (view.equals("monthly")) {
			incomeList = incomeService.findByUserIdAndMonth(userId, currentYear, currentMonth);
			recurringIncomeList = recurringIncomeService.findByUserIdAndMonth(userId, currentYear, currentMonth);
		} else {
			incomeList = incomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
			recurringIncomeList = recurringIncomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
		}

		// Combine and sort the income and recurring income lists
		List<Combine> combinedList = com.combineAndSortIncome(incomeList, recurringIncomeList);

		// Prepare the data for the chart
		Map<String, Object> chartData = com.prepareChartData(combinedList);

		// Return the chart data as JSON to the frontend
		return ResponseEntity.ok(chartData);
	}

	@GetMapping("/incomeTransaction")
	public String incomeTransactions(Model model) {
		// Just load the categories for the dropdowns
		Map<Integer, String> categoryMap = categoryDao.categoryMap("INCM");
		model.addAttribute("categoryMap", categoryMap);

		return "income/incomeTransactions";
	}

	@PostMapping("/incomeTransactions")
	@ResponseBody
	public List<IncomeTransaction> getIncomeTransactions(@RequestBody Map<String, String> params,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		String filterDate = params.get("filterDate");
		String view = params.get("singleDateFilter");
		String categoryId = params.get("singleDateCategory");

		TransactionUtil transactionUtil = new TransactionUtil();

		LocalDate currentDate = LocalDate.now();

		if (filterDate != null && !filterDate.isEmpty()) {
			currentDate = LocalDate.parse(filterDate);
		}

		List<Income> incomeList = null;
		List<RecurringIncome> recurringIncomeList = null;

		if (view == null || view.equals("day")) {
			incomeList = incomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
			recurringIncomeList = recurringIncomeService.findByUserIdAndSelectedDate(userId, Date.valueOf(currentDate));
		} else if (view.equals("month")) {
			incomeList = incomeService.findByUserIdAndMonth(userId, currentDate.getYear(), currentDate.getMonthValue());
			recurringIncomeList = recurringIncomeService.findByUserIdAndMonth(userId, currentDate.getYear(),
					currentDate.getMonthValue());
		} else if (view.equals("year")) {
			incomeList = incomeService.findByUserIdAndYear(userId, currentDate.getYear());
			recurringIncomeList = recurringIncomeService.findByUserIdAndYear(userId, currentDate.getYear());
		}

		List<IncomeTransaction> incomeTransactions = transactionUtil.combineIncomeLists(incomeList, recurringIncomeList,
				categoryId != null && !categoryId.isEmpty() ? Integer.parseInt(categoryId) : null);

		transactionUtil.sortIncomeByDate(incomeTransactions);
		return incomeTransactions;
	}

	@PostMapping("/incomeTransactionsRange")
	@ResponseBody
	public List<IncomeTransaction> getIncomeTransactionsByRange(@RequestBody Map<String, String> params,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		String start = params.get("startDate");
		String end = params.get("endDate");
		String categoryId = params.get("rangeDateCategory");

		TransactionUtil transactionUtil = new TransactionUtil();

		LocalDate currentDate = LocalDate.now();

		Date startDate = null;
		Date endDate = null;

		List<Income> incomeList = null;
		List<RecurringIncome> recurringIncomeList = null;

		if (start != null && end != null && !start.isEmpty() && !end.isEmpty()) {
			startDate = Date.valueOf(LocalDate.parse(start));
			endDate = Date.valueOf(LocalDate.parse(end));
			incomeList = incomeService.findByUserIdAndDateRange(userId, startDate, endDate);
			recurringIncomeList = recurringIncomeService.findByUserIdAndDateRange(userId, startDate, endDate);
		} else {
			incomeList = incomeService.findByUserIdAndYear(userId, currentDate.getYear());
			recurringIncomeList = recurringIncomeService.findByUserIdAndYear(userId, currentDate.getYear());
		}
		List<IncomeTransaction> incomeTransactions = transactionUtil.combineIncomeLists(incomeList, recurringIncomeList,
				categoryId != null && !categoryId.isEmpty() ? Integer.parseInt(categoryId) : null);

		transactionUtil.sortIncomeByDate(incomeTransactions);
		return incomeTransactions;
	}

	@RequestMapping("/updateIncome")
	public String updateIncome(@RequestParam("id") int id, @RequestParam("type") String type,
			@RequestParam("amount") double amount, @RequestParam("categoryId") int categoryId,
			@RequestParam("description") String description, @RequestParam("date") String date,
			@RequestParam(value = "frequency", required = false) String frequency, HttpSession httpSession,
			Model model) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		Map<Integer, String> categoryMap = categoryDao.categoryMap("INCM");
		model.addAttribute("categoryMap", categoryMap);
		System.out.println(id);
		Date sqlDate = Date.valueOf(date);

		if (type.equals("Regular")) {
			Income income = new Income();
			income.setId(id);
			income.setUserId(userId);
			income.setAmount(amount);
			income.setCategoryId(categoryId);
			income.setDescription(description);
			income.setDate(sqlDate);

			incomeService.update(income);
		} else if (type.equals("Recurrent") && frequency != null) {
			RecurringIncome recurringIncome = new RecurringIncome();
			recurringIncome.setId(id);
			recurringIncome.setUserId(userId);
			recurringIncome.setAmount(amount);
			recurringIncome.setCategoryId(categoryId);
			recurringIncome.setDescription(description);
			recurringIncome.setDate(sqlDate);
			recurringIncome.setFrequency(frequency);
			recurringIncomeService.update(recurringIncome);
		}

		return "income/incomeTransactions";
	}

	@RequestMapping("/editIncomePage")
	public String editIncomePage() {
		return "income/editIncome";
	}

	@RequestMapping("/editInc")
	@ResponseBody
	public String editForm(@RequestBody IncomeTransaction incomeTransaction, Model model, HttpSession httpSession) {
		Map<Integer, String> categoryMap = categoryDao.categoryMap("INCM");
		try {
			httpSession.setAttribute("editTransaction", incomeTransaction);
			httpSession.setAttribute("categoryMap", categoryMap);
		} catch (Exception e) {
			return "failed";
		}
		return "success";
	}

	@PostMapping("/deleteInc")
	@ResponseBody
	public String deleteIncome(@RequestBody IncomeTransaction incomeTransaction) {
		try {
			if ((incomeTransaction.getType()).equals("Regular")) {
				incomeService.delete(incomeTransaction.getId());
			} else {
				recurringIncomeService.delete(incomeTransaction.getId());
			}
		} catch (Exception e) {
			return "failed";
		}
		return "success";
	}

	@PostMapping("/uploadIncomeExcel")
	public String uploadIncomeExcel(@RequestParam("file") MultipartFile file, RedirectAttributes redirectAttributes,
			HttpSession httpSession) {
		User user = (User) httpSession.getAttribute("user");
		int userId = user.getId();
		if (!file.isEmpty()) {
			try {
				// Call your Excel processing method here
				incomeService.processExcelFile(file, userId);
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