package com.pft.service;

import java.io.InputStream;
import java.sql.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.web.multipart.MultipartFile;

import com.pft.dao.CategoryDao;
import com.pft.dao.ExpenseDao;
import com.pft.dao.RecurringExpenseDao;
import com.pft.model.Category;
import com.pft.model.Expense;
import com.pft.model.RecurringExpense;
import com.pft.util.InvalidExcelFormatException;

@Repository
public class ExpensesService {

	private final ExpenseDao expenseDao;
	private final RecurringExpenseDao reccDao;

	@Autowired
	private CategoryDao categoryDao;

	@Autowired
	public ExpensesService(ExpenseDao expenseDao, RecurringExpenseDao reccDao) {
		this.expenseDao = expenseDao;
		this.reccDao = reccDao;
	}

	public Optional<Expense> findById(int id) {
		return expenseDao.findById(id);
	}

	public List<Expense> findByUserId(int userId) {
		return expenseDao.findByUserId(userId);
	}

	public List<Expense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		return expenseDao.findByUserIdAndDateRange(userId, startDate, endDate);
	}

	public List<Expense> findByUserIdAndCategory(int userId, int categoryId) {
		return expenseDao.findByUserIdAndCategory(userId, categoryId);
	}

	public boolean update(Expense expense) {
		return expenseDao.update(expense);
	}

	public boolean delete(int id) {
		return expenseDao.delete(id);
	}

	public double getTotalExpenseByUserId(int userId) {
		return expenseDao.getTotalExpenseByUserId(userId);
	}

	public double getTotalExpenseByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		return expenseDao.getTotalExpenseByUserIdAndDateRange(userId, startDate, endDate);
	}

	public Expense saveRegularExpense(Expense expense) {
		return expenseDao.saveRegularExpense(expense);
	}

	public List<Expense> findByUserIdAndMonth(int userId, int year, int month) {
		return expenseDao.findByUserIdAndMonth(userId, year, month);
	}

	public List<Expense> findByUserIdAndYear(int userId, int year) {
		return expenseDao.findByUserIdAndYear(userId, year);
	}

	public List<Expense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		return expenseDao.findByUserIdAndSelectedDate(userId, selectedDate);
	}

	public double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId) {
		return expenseDao.getTotalExpenseByUserIdAndDateRangeAndCategory(userId, startDate, endDate, catId);
	}

	public void processExcelFile(MultipartFile file, int userId) {

		List<Category> expenseCategories = categoryDao.getIncomeCategories();
		Map<String, Integer> categoryMap = new HashMap<>();

		for (Category category : expenseCategories) {
			categoryMap.put(category.getName(), category.getId());
		}
		try (InputStream inputStream = file.getInputStream()) {
			Workbook workbook = new XSSFWorkbook(inputStream);
			Sheet sheet = workbook.getSheetAt(0);

			Map<String, Integer> headerMap = new HashMap<>();
			Row headerRow = sheet.getRow(0);

			if (headerRow == null) {
				throw new InvalidExcelFormatException("Excel file has no header row.");
			}

			for (Cell cell : headerRow) {
				headerMap.put(cell.getStringCellValue().trim().toUpperCase(), cell.getColumnIndex());
			}

			// Required headers
			String[] requiredHeaders = { "TYPE (REGULAR/RECURRENT)", "AMOUNT", "CATEGORY", "DESCRIPTION",
					"DATE (MM-DD-YYYY)", "FREQUENCY (RANDOM/DAIL/WKLY/MNTH)" };

			for (String header : requiredHeaders) {
				if (!headerMap.containsKey(header)) {
					throw new InvalidExcelFormatException("Missing required column: " + header);
				}
			}

			for (int i = 1; i < sheet.getLastRowNum(); i++) {
				Row row = sheet.getRow(i);
				if (row == null || row.getCell(0) == null)
					continue;

				try {
					String type = row.getCell(headerMap.get("TYPE (REGULAR/RECURRENT)")).getStringCellValue().trim();
					double amount = row.getCell(headerMap.get("AMOUNT")).getNumericCellValue();
					int categoryId = (int) categoryMap.get(row.getCell(headerMap.get("CATEGORY")).getStringCellValue());
					String description = row.getCell(headerMap.get("DESCRIPTION")).getStringCellValue().trim();
					Date date = new Date(row.getCell(headerMap.get("DATE (MM-DD-YYYY)")).getDateCellValue().getTime());

					if ("REGULAR".equalsIgnoreCase(type)) {
						Expense expense = new Expense();
						expense.setUserId(userId);
						expense.setAmount(amount);
						expense.setCategoryId(categoryId);
						expense.setDescription(description);
						expense.setDate(date);
						expenseDao.saveRegularExpense(expense);
					} else if ("RECURRENT".equalsIgnoreCase(type)) {
						String frequency = row.getCell(headerMap.get("FREQUENCY (RANDOM/DAIL/WKLY/MNTH)"))
								.getStringCellValue().trim();
						RecurringExpense rec = new RecurringExpense();
						rec.setUserId(userId);
						rec.setAmount(amount);
						rec.setCategoryId(categoryId);
						rec.setDescription(description);
						rec.setDate(date);
						rec.setFrequency(frequency);
						reccDao.addRecurringExpense(rec);
					}
				} catch (Exception rowEx) {
					// Optionally log and skip problematic rows
					rowEx.printStackTrace();
					System.err.println("Error processing row " + (i + 1) + ": " + rowEx.getMessage());
				}
			}

		} catch (InvalidExcelFormatException e) {
			throw e; // Let controller catch it and show appropriate message
		} catch (Exception e) {
			e.printStackTrace();
			throw new RuntimeException("Failed to process Excel file.");
		}
	}

}