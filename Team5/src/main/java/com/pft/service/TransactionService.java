package com.pft.service;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.TransactionDAO;
import com.pft.model.Transaction;

@Service
public class TransactionService {
	@Autowired
	private final TransactionDAO transactionDao;

	// Constructor injection of DAO
	public TransactionService(TransactionDAO transactionDao) {
		this.transactionDao = transactionDao;
	}

	public List<Transaction> findByDateRange(int userId, Date startDate, Date endDate) {
		return transactionDao.findByDateRange(userId, startDate, endDate);
	}

	// Fetch filtered transactions based on date range and type
	public List<Transaction> getFilteredTransactions(Date fromDate, Date toDate, String type, int userId) {
		return transactionDao.getFilteredTransactions(fromDate, toDate, type, userId);
	}

	public List<Transaction> getLastThreeTransactionsByUser(int userId) {
		return transactionDao.getLast3TransactionsByUser(userId);
	}

}
