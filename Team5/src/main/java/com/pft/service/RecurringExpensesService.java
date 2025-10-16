package com.pft.service;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.pft.dao.RecurringExpenseDao;
import com.pft.model.RecurringExpense;

@Repository
public class RecurringExpensesService {

	private final RecurringExpenseDao reccDao;

	@Autowired
	public RecurringExpensesService(RecurringExpenseDao reccDao) {

		this.reccDao = reccDao;
	}

	public RecurringExpense findById(Integer id) {
		return reccDao.findById(id);
	}

	public List<RecurringExpense> findByUserId(Integer userId) {
		return reccDao.findByUserId(userId);
	}

	public RecurringExpense addRecurringExpense(RecurringExpense recurringExpense) {
		return reccDao.addRecurringExpense(recurringExpense);
	}

	public boolean update(RecurringExpense recurringExpense) {
		return reccDao.update(recurringExpense);
	}

	public boolean delete(Integer id) {
		return reccDao.delete(id);
	}

	public List<RecurringExpense> findByUserIdAndCategoryId(Integer userId, Integer categoryId) {
		return reccDao.findByUserIdAndCategoryId(userId, categoryId);
	}

	public List<RecurringExpense> findByUserIdAndMonth(int userId, int year, int month) {
		return reccDao.findByUserIdAndMonth(userId, year, month);
	}

	public List<RecurringExpense> findByUserIdAndYear(int userId, int year) {
		return reccDao.findByUserIdAndYear(userId, year);
	}

	public List<RecurringExpense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		return reccDao.findByUserIdAndSelectedDate(userId, selectedDate);
	}

	public List<RecurringExpense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		// TODO Auto-generated method stub
		return reccDao.findByUserIdAndDateRange(userId, startDate, endDate);
	}

	public double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId) {
		return reccDao.getTotalExpenseByUserIdAndDateRangeAndCategory(userId, startDate, endDate, catId);
	}

}