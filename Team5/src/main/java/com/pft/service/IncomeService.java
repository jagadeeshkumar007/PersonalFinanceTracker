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
import com.pft.dao.IncomeDao;
import com.pft.dao.RecurringIncomeDao;
import com.pft.model.Category;
import com.pft.model.Income;
import com.pft.model.RecurringIncome;
import com.pft.util.InvalidExcelFormatException;

@Repository
public class IncomeService {

	private final IncomeDao incomeDao;
	private final RecurringIncomeDao reccDao;

	@Autowired
	private CategoryDao categoryDao;

	@Autowired
	public IncomeService(IncomeDao incomeDao, RecurringIncomeDao reccDao) {
		this.incomeDao = incomeDao;
		this.reccDao = reccDao;
	}

	public Optional<Income> findById(int id) {
		return incomeDao.findById(id);
	}

	public List<Income> findByUserId(int userId) {
		return incomeDao.findByUserId(userId);
	}

	public List<Income> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		return incomeDao.findByUserIdAndDateRange(userId, startDate, endDate);
	}

	public List<Income> findByUserIdAndCategory(int userId, int categoryId) {
		return incomeDao.findByUserIdAndCategory(userId, categoryId);
	}

	public boolean update(Income income) {
		return incomeDao.update(income);
	}

	public boolean delete(int id) {
		return incomeDao.delete(id);
	}

	public double getTotalIncomeByUserId(int userId) {
		return incomeDao.getTotalIncomeByUserId(userId);
	}

	public double getTotalIncomeByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		return incomeDao.getTotalIncomeByUserIdAndDateRange(userId, startDate, endDate);
	}

	public Income saveRegularIncome(Income income) {
		return incomeDao.saveRegularIncome(income);
	}

	public List<Income> findByUserIdAndMonth(int userId, int year, int month) {
		return incomeDao.findByUserIdAndMonth(userId, year, month);
	}

	public List<Income> findByUserIdAndYear(int userId, int year) {
		return incomeDao.findByUserIdAndYear(userId, year);
	}

	public List<Income> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		return incomeDao.findByUserIdAndSelectedDate(userId, selectedDate);
	}

	public void processExcelFile(MultipartFile file, int userId) {
		List<Category> incomeCategories = categoryDao.getIncomeCategories();
		Map<String, Integer> categoryMap = new HashMap<>();

		for (Category category : incomeCategories) {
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
						Income income = new Income();
						income.setUserId(userId);
						income.setAmount(amount);
						income.setCategoryId(categoryId);
						income.setDescription(description);
						income.setDate(date);
						incomeDao.saveRegularIncome(income);
					} else if ("RECURRENT".equalsIgnoreCase(type)) {
						String frequency = row.getCell(headerMap.get("FREQUENCY (RANDOM/DAIL/WKLY/MNTH)"))
								.getStringCellValue().trim();
						RecurringIncome rec = new RecurringIncome();
						rec.setUserId(userId);
						rec.setAmount(amount);
						rec.setCategoryId(categoryId);
						rec.setDescription(description);
						rec.setDate(date);
						rec.setFrequency(frequency);
						reccDao.addRecurringIncome(rec);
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