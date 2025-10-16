package com.pft.service;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.pft.dao.RecurringIncomeDao;
import com.pft.model.RecurringIncome;

@Repository
public class RecurringIncomeService {

	private final RecurringIncomeDao reccDao;

	@Autowired
	public RecurringIncomeService(RecurringIncomeDao reccDao) {

		this.reccDao = reccDao;
	}

	public RecurringIncome findById(Integer id) {
		return reccDao.findById(id);
	}

	public List<RecurringIncome> findByUserId(Integer userId) {
		return reccDao.findByUserId(userId);
	}

	public RecurringIncome addRecurringIncome(RecurringIncome recurringIncome) {
		return reccDao.addRecurringIncome(recurringIncome);
	}

	public boolean update(RecurringIncome recurringIncome) {
		return reccDao.update(recurringIncome);
	}

	public boolean delete(Integer id) {
		return reccDao.delete(id);
	}

	public List<RecurringIncome> findByUserIdAndCategoryId(Integer userId, Integer categoryId) {
		return reccDao.findByUserIdAndCategoryId(userId, categoryId);
	}

	public List<RecurringIncome> findByUserIdAndMonth(int userId, int year, int month) {
		return reccDao.findByUserIdAndMonth(userId, year, month);
	}

	public List<RecurringIncome> findByUserIdAndYear(int userId, int year) {
		return reccDao.findByUserIdAndYear(userId, year);
	}

	public List<RecurringIncome> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		return reccDao.findByUserIdAndSelectedDate(userId, selectedDate);
	}

	public List<RecurringIncome> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		return reccDao.findByUserIdAndDateRange(userId, startDate, endDate);
	}

}